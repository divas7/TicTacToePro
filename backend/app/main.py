from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.routes import health, scores, settings

app = FastAPI(
    title="TicTacToePro Backend",
    description="API for TicTacToePro iOS Game",
    version="1.0.0"
)

# CORS Configuration
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Include Routers
app.include_router(health.router, prefix="/health", tags=["Health"])
app.include_router(scores.router, prefix="/scores", tags=["Scores"])
app.include_router(settings.router, prefix="/settings", tags=["Settings"])

@app.get("/")
async def root():
    return {"message": "Welcome to TicTacToePro API"}
