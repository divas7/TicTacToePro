from typing import List, Dict
from app.models.schemas import Score, Settings

class InMemoryStore:
    def __init__(self):
        self.scores: List[Score] = []
        self.settings: Settings = Settings()
        self.score_counter = 0

    def add_score(self, score_data) -> Score:
        self.score_counter += 1
        new_score = Score(id=self.score_counter, **score_data.dict())
        self.scores.append(new_score)
        return new_score

    def get_scores(self) -> List[Score]:
        return sorted(self.scores, key=lambda x: x.score, reverse=True)

    def update_settings(self, new_settings) -> Settings:
        self.settings = Settings(**new_settings.dict())
        return self.settings

    def get_settings(self) -> Settings:
        return self.settings

store = InMemoryStore()
