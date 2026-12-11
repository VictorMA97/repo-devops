"""API mínima usada por todas las plantillas del repo."""

import os

from fastapi import FastAPI, Response
from prometheus_client import CONTENT_TYPE_LATEST, Counter, generate_latest

VERSION = os.getenv("APP_VERSION", "dev")

app = FastAPI(title="sample-api", version=VERSION)

REQUESTS = Counter("sample_api_requests_total", "Peticiones recibidas", ["endpoint"])


@app.get("/")
def root() -> dict:
    REQUESTS.labels(endpoint="/").inc()
    return {"service": "sample-api", "version": VERSION, "env": os.getenv("APP_ENV", "local")}


@app.get("/healthz")
def healthz() -> dict:
    return {"status": "ok"}


@app.get("/readyz")
def readyz() -> dict:
    return {"status": "ready"}


@app.get("/metrics")
def metrics() -> Response:
    return Response(generate_latest(), media_type=CONTENT_TYPE_LATEST)
