# AI Budgeting App - Final Project

## Description
A Flutter mobile app with a Python Flask backend that provides AI-powered budgeting tips to help low-income families manage money better. Uses OpenAI GPT-3.5 for generating advice.

## How to Run

### Backend
1. Navigate to `backend/`
2. Install dependencies: `pip install -r requirements.txt`
3. Set your OpenAI API key as environment variable `OPENAI_API_KEY`
4. Run: `python app.py`

### Frontend
1. Navigate to `frontend/budget_ai_app/`
2. Run Flutter app: `flutter run`
3. Enter monthly income and expenses, press 'Get Tips'

### Notes
- Replace backend URL in Flutter code with your server IP if not running locally on emulator.
