from fastapi import APIRouter
from app.models.schemas import Settings, SettingsCreate
from app.services.store import store

router = APIRouter()

@router.get("/", response_model=Settings)
async def get_settings():
    return store.get_settings()

@router.post("/", response_model=Settings)
async def update_settings(settings: SettingsCreate):
    return store.update_settings(settings)
