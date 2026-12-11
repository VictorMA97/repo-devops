from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_root():
    r = client.get("/")
    assert r.status_code == 200
    assert r.json()["service"] == "sample-api"


def test_healthz():
    assert client.get("/healthz").json() == {"status": "ok"}


def test_readyz():
    assert client.get("/readyz").status_code == 200


def test_metrics_exposes_counter():
    client.get("/")
    body = client.get("/metrics").text
    assert "sample_api_requests_total" in body
