# Offline Python: FastAPI, AI, OCR

Windows Python 3.12 environment for **offline** FastAPI, AI/ML, and OCR development.

## What is included

- FastAPI, Uvicorn, Pydantic, SQLAlchemy, Jupyter
- PyTorch (CPU), Transformers, LangChain, sentence-transformers
- EasyOCR, OpenCV, Pillow, PyMuPDF, pytesseract
- All pip wheels under `vendor/wheels` (install with no internet)
- EasyOCR English models under `vendor/easyocr_models`
- DistilBERT sentiment model under `vendor/hf_models`

GitHub blocks files over 100MB, so the offline zip is split under `offline-zip/`.

## Restore the zip (after clone)

```powershell
.\scripts\join_zip.ps1
Expand-Archive -Force .\offline-python-env.zip -DestinationPath .
.\scripts\install_offline.ps1
```

## First-time setup on this machine

Packages are already installed in `.venv`. Activate with:

```powershell
.\.venv\Scripts\Activate.ps1
```

Offline reinstall from wheels:

```powershell
.\scripts\install_offline.ps1
```

## Run examples

```powershell
.\.venv\Scripts\Activate.ps1

# FastAPI  ->  http://127.0.0.1:8000/docs
python examples\fastapi_app.py

# OCR (needs an image file)
python examples\ocr_example.py path\to\image.png

# Local sentiment model (no internet)
python examples\ai_example.py
```

`pytesseract` also needs a Tesseract binary on PATH. EasyOCR does **not**.

## Online rebuild of the wheel cache

```powershell
.\scripts\download_wheels.ps1
```

Requires Python 3.12 64-bit on Windows.
