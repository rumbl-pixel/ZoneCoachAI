# ZoneCoachAI Backend

Secure server-side AI coaching API for ZoneCoachAI.

The iOS app should call this backend instead of calling OpenAI directly. `OPENAI_API_KEY` stays on the server.

## Setup

```powershell
cd backend
npm install
Copy-Item .env.example .env.local
```

Fill `backend\.env.local`:

```env
OPENAI_API_KEY=your-server-side-openai-key
OPENAI_MODEL=gpt-5.1-mini
ZONECOACH_API_KEY=make-this-a-long-random-client-key
PORT=8787
ALLOWED_ORIGINS=
```

## Run

```powershell
npm run dev
```

## Test

```powershell
npm test
```

## API

`GET /health`

Returns service status.

`POST /v1/coach/recommendation`

Headers:

```http
Authorization: Bearer <ZONECOACH_API_KEY>
Content-Type: application/json
```

Body:

```json
{
  "userGoal": "Improve endurance for hiking",
  "snapshot": {
    "zone": { "lowerBound": 128, "upperBound": 145 },
    "weeklyZone2Minutes": 80,
    "weeklyTargetMinutes": 150,
    "averageCompliance": 0.82,
    "restingHeartRate": 54,
    "hrvMilliseconds": 62,
    "vo2Max": 47.2,
    "recentWorkouts": []
  }
}
```

Response:

```json
{
  "headline": "Hold the aerobic line",
  "summary": "Your control is solid...",
  "nextWorkout": "Run or ride 35 minutes at 128-145 bpm.",
  "recoveryNote": "Keep it conversational..."
}
```
