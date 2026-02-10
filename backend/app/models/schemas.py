from pydantic import BaseModel
from typing import List, Optional
from datetime import datetime

class ScoreBase(BaseModel):
    player_name: str
    score: int
    date: datetime = datetime.now()

class ScoreCreate(ScoreBase):
    pass

class Score(ScoreBase):
    id: int

class SettingsBase(BaseModel):
    difficulty: str = "medium"
    sound_enabled: bool = True
    dark_mode: bool = False

class SettingsCreate(SettingsBase):
    pass

class Settings(SettingsBase):
    pass
