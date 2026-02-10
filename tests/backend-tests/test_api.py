from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)

def test_health_check():
    response = client.get("/health/")
    assert response.status_code == 200
    assert response.json() == {"status": "healthy"}

def test_create_and_get_scores():
    # Create a score
    score_data = {"player_name": "Test Player", "score": 100}
    response = client.post("/scores/", json=score_data)
    assert response.status_code == 200
    data = response.json()
    assert data["player_name"] == "Test Player"
    assert data["score"] == 100
    assert "id" in data

    # Get scores
    response = client.get("/scores/")
    assert response.status_code == 200
    data = response.json()
    assert len(data) >= 1
    assert data[0]["player_name"] == "Test Player"

def test_get_and_update_settings():
    # Get default settings
    response = client.get("/settings/")
    assert response.status_code == 200
    data = response.json()
    assert data["difficulty"] == "medium"

    # Update settings
    settings_data = {"difficulty": "hard", "sound_enabled": False, "dark_mode": True}
    response = client.post("/settings/", json=settings_data)
    assert response.status_code == 200
    data = response.json()
    assert data["difficulty"] == "hard"
    assert data["sound_enabled"] == False
