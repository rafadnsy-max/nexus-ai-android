import os
import httpx

from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, Field

app = FastAPI(
    title="NEXUS AI Backend",
    version="1.2.0"
)

BASE_URL = "https://zaka.la/v1"

API_KEY = os.getenv("ZAKA_API_KEY")
DEFAULT_MODEL = os.getenv("ZAKA_MODEL", "")


def get_headers():
    return {
        "Authorization": f"Bearer {API_KEY}",
        "Content-Type": "application/json"
    }


class ChatRequest(BaseModel):
    message: str = Field(
        min_length=1,
        max_length=8000
    )


@app.get("/")
def home():
    return {
        "app": "NEXUS AI",
        "status": "online",
        "version": "1.2.0"
    }


@app.get("/health")
def health():
    return {
        "status": "healthy",
        "service": "NEXUS AI"
    }


@app.get("/models")
async def get_models():

    if not API_KEY:
        raise HTTPException(
            status_code=503,
            detail="API key belum dikonfigurasi."
        )

    try:
        async with httpx.AsyncClient(
            timeout=30
        ) as client:

            response = await client.get(
                f"{BASE_URL}/models",
                headers=get_headers()
            )

            response.raise_for_status()
            result = response.json()

        models = [
            item["id"]
            for item in result.get("data", [])
            if isinstance(item, dict)
            and item.get("id")
        ]

        return {
            "success": True,
            "count": len(models),
            "models": models
        }

    except httpx.HTTPStatusError:
        raise HTTPException(
            status_code=502,
            detail="Gagal mengambil daftar model Zaka."
        )

    except (httpx.RequestError, ValueError):
        raise HTTPException(
            status_code=502,
            detail="Koneksi ke Zaka gagal."
        )


@app.post("/chat")
async def chat(request: ChatRequest):

    if not API_KEY:
        raise HTTPException(
            status_code=503,
            detail="API key belum dikonfigurasi."
        )

    if not DEFAULT_MODEL:
        raise HTTPException(
            status_code=503,
            detail="Model AI belum dipilih."
        )

    payload = {
        "model": DEFAULT_MODEL,
        "messages": [
            {
                "role": "system",
                "content": (
                    "Kamu adalah NEXUS AI, "
                    "asisten AI multifungsi. "
                    "Jawab dengan jelas, akurat, "
                    "dan gunakan bahasa pengguna."
                )
            },
            {
                "role": "user",
                "content": request.message
            }
        ],
        "stream": False,
        "max_tokens": 512
    }

    try:
        async with httpx.AsyncClient(
            timeout=60
        ) as client:

            response = await client.post(
                f"{BASE_URL}/chat/completions",
                headers=get_headers(),
                json=payload
            )

            response.raise_for_status()
            result = response.json()

        answer = (
            result["choices"][0]
            ["message"]["content"]
        )

        return {
            "success": True,
            "reply": answer,
            "model": DEFAULT_MODEL
        }

    except httpx.HTTPStatusError:
        raise HTTPException(
            status_code=502,
            detail="Permintaan AI gagal. Periksa model, saldo, dan izin API."
        )

    except (
        httpx.RequestError,
        KeyError,
        IndexError,
        TypeError
    ):
        raise HTTPException(
            status_code=502,
            detail="Gagal mendapatkan jawaban AI."
        )
