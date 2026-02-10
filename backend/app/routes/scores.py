from fastapi import APIRouter, HTTPException
from typing import List
from app.models.schemas import Score, ScoreCreate
from app.services.store import store

router = APIRouter()

@router.get("/", response_model=List[Score])
async def get_scores():
    return store.get_scores()

@router.post("/", response_model=Score)
async def create_score(score: ScoreCreate):
    return store.add_score(score)
