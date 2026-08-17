"""Minimal FastAPI app for offline local development."""

from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI(title="Offline FastAPI example")


class EchoIn(BaseModel):
    text: str


@app.get("/health")
def health() -> dict[str, str]:
    return {"status": "ok"}


@app.post("/echo")
def echo(payload: EchoIn) -> dict[str, str]:
    return {"echo": payload.text}


if __name__ == "__main__":
    import uvicorn

    uvicorn.run("fastapi_app:app", host="127.0.0.1", port=8000, reload=True)
