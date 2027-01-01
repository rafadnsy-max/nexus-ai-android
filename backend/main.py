from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI(
    title="NEXUS AI Backend",
    version="1.0.0"
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/")
def home():
    return {
        "app": "NEXUS AI",
        "status": "online",
        "message": "Backend berhasil dijalankan!"
    }

@app.get("/health")
def health():
    return {
        "status": "healthy",
        "service": "NEXUS AI"
    }
