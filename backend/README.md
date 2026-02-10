# TicTacToePro Backend

This is the FastAPI backend for the TicTacToePro iOS application.

## Setup

1.  **Install Dependencies**:
    ```bash
    pip install -r requirements.txt
    ```

2.  **Run Locally**:
    ```bash
    uvicorn app.main:app --reload
    ```
    The API will be available at `http://localhost:8000`.

3.  **Run with Docker**:
    ```bash
    docker-compose up --build
    ```

## API Documentation

Once the server is running, visit `http://localhost:8000/docs` for the interactive Swagger UI.

## Testing

Run tests with pytest:
```bash
pytest
```
