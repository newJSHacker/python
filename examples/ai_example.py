"""Local Transformers pipeline example (no network after models are cached)."""

from pathlib import Path

from transformers import pipeline

ROOT = Path(__file__).resolve().parents[1]
MODEL_DIR = ROOT / "vendor" / "hf_models" / "distilbert-base-uncased-finetuned-sst-2-english"


def sentiment(text: str) -> dict:
    model_id = str(MODEL_DIR) if MODEL_DIR.exists() else "distilbert-base-uncased-finetuned-sst-2-english"
    clf = pipeline("sentiment-analysis", model=model_id, local_files_only=MODEL_DIR.exists())
    return clf(text)[0]


if __name__ == "__main__":
    print(sentiment("Offline FastAPI and OCR development is working."))
