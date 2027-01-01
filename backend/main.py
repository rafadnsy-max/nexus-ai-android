import os
import httpx

from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, Field

app = FastAPI(
    title="NEXUS AI Backend",
    version="1.1.0"
)

ZAKA_API_KEY = os.getenv("ZAKA_API_KEY")
ZAKA_BASE_URL = "https://zaka.la/v1"
ZAKA_MODEL = os.getenv("ZAKA_MODEL", "zaka-fast")


class ChatRequest(BaseModel):
    message: str = Field(min_length=1, max_length=8000)


@app.get("/")
def home():
    return {
        "app": "NEXUS AI",
        "status": "online"
    }


@app.get("/health")
def health():
    return {
        "status": "healthy",
        "service": "NEXUS AI"
    }


@app.post("/chat")
async def chat(request: ChatRequest):

    if not ZAKA_API_KEY:
        raise HTTPException(
            status_code=503,
            detail="AI API belum dikonfigurasi."
        )

    headers = {
        "Authorization": f"Bearer {ZAKA_API_KEY}",
        "Content-Type": "application/json"
    }

    payload = {
        "model": ZAKA_MODEL,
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
        "stream": False
    }

    try:
        async with httpx.AsyncClient(
            timeout=60.0
        ) as client:

            response = await client.post(
                f"{ZAKA_BASE_URL}/chat/completions",
                headers=headers,
                json=payload
            )

            response.raise_for_status()
            result = response.json()

        answer = result["choices"][0]["message"]["content"]

        return {
            "success": True,
            "reply": answer,
            "model": ZAKA_MODEL
        }

    except httpx.HTTPStatusError as error:
        raise HTTPException(
            status_code=502,
            detail="Penyedia AI menolak permintaan. Periksa konfigurasi API."
        )

    except (httpx.RequestError, KeyError, IndexError):
        raise HTTPException(
            status_code=502,
            detail="Gagal mendapatkan jawaban dari layanan AI."
        )
