# QuickPoll

A modern full-stack poll and voting application. Create polls, add options, vote, and view results.

## Tech Stack

- **Frontend:** Flutter (web / mobile)
- **Backend:** Node.js, Express
- **Database:** SQLite with Prisma ORM

## Prerequisites

- Node.js 18+
- Flutter 3.x (for frontend)
- npm

## Quick Start

### 1. Backend

```bash
cd backend
npm install
cp .env.example .env
npx prisma migrate dev
npm run dev
```

The API runs at **http://localhost:3000**.

### 2. Frontend (Flutter)

If the Flutter project was created manually (no `android/` or `ios/` folders), run once to add platform support:

```bash
cd frontend
flutter create . --project-name quickpoll
```

Then:

```bash
flutter pub get
flutter run -d chrome
```

For Android emulator, the app uses `http://localhost:3000` by default. If the emulator cannot reach it, use the host machine IP or run with:

```bash
flutter run -d chrome --dart-define=API_BASE_URL=http://10.0.2.2:3000
```

(Use your machine’s IP instead of `10.0.2.2` if needed.)

### 3. Use the app

1. Open the Flutter app (web or device).
2. Create a poll with a question and at least 2 options.
3. Open a poll to see results and vote.
4. Delete a poll from the poll detail screen (trash icon in the app bar).

## API Endpoints

| Method   | Endpoint           | Description        |
|----------|--------------------|--------------------|
| GET      | /health            | Health check       |
| GET      | /polls             | List all polls     |
| GET      | /polls/:id         | Get one poll       |
| POST     | /polls             | Create poll        |
| POST     | /polls/:id/vote    | Vote (body: `{ "optionId": number }`) |
| DELETE   | /polls/:id         | Delete poll        |

## Project Structure

```
Quick Poll/
├── backend/          # Node.js + Express + Prisma
│   ├── prisma/       # Schema and migrations
│   └── src/
│       ├── controllers/
│       ├── routes/
│       ├── services/
│       ├── middleware/
│       ├── config/
│       └── utils/
├── frontend/         # Flutter app
│   └── lib/
│       ├── core/     # API client, constants
│       ├── models/
│       ├── services/
│       ├── screens/
│       ├── widgets/
│       ├── providers/
│       └── utils/
├── PLAN.md           # Technical architecture
├── STYLE.md          # Design system
└── TODO.md           # Implementation checklist
```

## Design

See **STYLE.md** for colors (Indigo primary, green accent), typography, and screen layouts.

## License

MIT
