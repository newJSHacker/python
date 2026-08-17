"""EasyOCR example. Models are loaded from vendor/easyocr_models when present."""

from pathlib import Path

import easyocr

ROOT = Path(__file__).resolve().parents[1]
MODEL_DIR = ROOT / "vendor" / "easyocr_models"


def read_text(image_path: str, languages: list[str] | None = None) -> list[str]:
    kwargs = {"lang_list": languages or ["en"], "gpu": False}
    if MODEL_DIR.exists():
        kwargs["model_storage_directory"] = str(MODEL_DIR)
        kwargs["download_enabled"] = False
    reader = easyocr.Reader(**kwargs)
    return [item[1] for item in reader.readtext(image_path)]


if __name__ == "__main__":
    import sys

    if len(sys.argv) < 2:
        print("Usage: python ocr_example.py <image_path>")
        raise SystemExit(1)
    print("\n".join(read_text(sys.argv[1])))
