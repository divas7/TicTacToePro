# TicTacToePro

A production-ready, full-stack Tic Tac Toe ecosystem featuring an iOS App, a Web Frontend, and a decoupled FastAPI Backend.

## 🌟 Project Overview

**TicTacToePro** is designed with scalability and clean architecture in mind. It provides multiple ways to play while maintaining a centralized backend for future online features.

-   **Frontend (iOS)**: built with SwiftUI & MVVM.
-   **Web Frontend**: A premium, responsive glassmorphism UI built with Vanilla JS/CSS.
-   **Backend**: A high-performance FastAPI server with Pydantic models and in-memory storage.

---

## 📂 Repository Structure

-   `frontend/`: iOS SwiftUI application source.
-   `web-frontend/`: Browser-based version with rich audio/haptic feedback.
-   `backend/`: FastAPI REST API server.
-   `shared/`: Shared assets, documentation, and API contracts.
-   `tests/`: Unit and integration test suites.
-   `docker-compose.yml`: Standardized environment for the backend.

---

## 🚀 Getting Started

### 1. Web Version (Easiest)
Navigate to `web-frontend/` and open `index.html` in your favorite browser.
-   **Features**: Dynamic sound generation, Haptic feedback, Modern UI.

### 2. Backend (FastAPI)
Navigate to `backend/` and run:
```bash
pip install -r requirements.txt
uvicorn app.main:app --reload
```
View interactive documentation at `http://localhost:8000/docs`.

### 3. iOS App (SwiftUI)
Open the `frontend/` directory. Create a new Xcode project and drag the source files (`Views`, `ViewModels`, `Models`, `Services`) into it.

---

## 🛠 Features

-   [x] **Offline Multiplayer**: Play with friends locally on iOS or Web.
-   [x] **MVVM Architecture**: Clean separation of concerns.
-   [x] **Rich Aesthetics**: Glassmorphism design with smooth animations.
-   [x] **Audio/Haptics**: Immersive feedback on every move.
-   [x] **API Ready**: Backend endpoints for scores and settings.
-   [x] **Dockerized**: Easy deployment for the API layer.

---

## 🔮 Future Roadmap

-   [ ] **Online Play**: WebSocket integration for real-time remote matches.
-   [ ] **AI Opponent**: Minimax algorithm implementation.
-   [ ] **Global Leaderboards**: Persisted storage via PostgreSQL.
-   [ ] **Auth**: User accounts and profiles.

---

## 📝 License

This project is licensed under the MIT License - see the `LICENSE` file for details.
