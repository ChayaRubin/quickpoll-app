# QuickPoll — Implementation Todo List

Follow this list **in order**. Each phase depends on the previous. Check off items as you complete them.

---

## Phase 1 — Backend foundation

- [x] **1.1** Create `backend/` folder and init Node project (`package.json`, `npm install express cors prisma @prisma/client`)
- [x] **1.2** Set up Express app: `src/index.js` or `src/app.js`, listen on `PORT` from env
- [x] **1.3** Add CORS middleware for Flutter web
- [x] **1.4** Add `src/config/index.js` — load `PORT`, `DATABASE_URL` from `.env`; create `.env.example`
- [x] **1.5** Add `src/utils/asyncHandler.js` — wrap route handlers so async errors go to error middleware
- [x] **1.6** Add global error middleware — catch errors, return `{ error: string }` with 400/404/500
- [x] **1.7** Add GET `/health` route (returns 200) to verify server runs
- [x] **1.8** Init Prisma: `npx prisma init`; set provider to `sqlite` in `schema.prisma`
- [x] **1.9** Define Prisma schema: **Poll** (id, question, createdAt, createdBy), **Option** (id, pollId, text, votesCount), **Vote** (id, pollId, optionId, createdAt); relations and cascade on delete
- [x] **1.10** Run `npx prisma migrate dev --name init` and generate client

---

## Phase 2 — Backend CRUD & vote

- [x] **2.1** Create `src/controllers/pollController.js` — handlers for list, getById, create, delete
- [x] **2.2** Create `src/services/pollService.js` — business logic using Prisma: getPolls, getPollById, createPoll (with options), deletePoll (cascade)
- [x] **2.3** Create `src/routes/pollRoutes.js` — GET `/polls`, GET `/polls/:id`, POST `/polls`, DELETE `/polls/:id`; wire to controller
- [x] **2.4** Add validation for POST `/polls`: non-empty question, options array length ≥ 2, each option text non-empty; return 400 with message
- [x] **2.5** Mount poll routes in main app (e.g. `app.use('/polls', pollRoutes)`)
- [x] **2.6** Add vote: in service, `vote(pollId, optionId)` — verify poll & option exist, create Vote, increment option.votesCount; in controller + route POST `/polls/:id/vote` body `{ optionId }`; return updated poll with options
- [x] **2.7** Validate vote request: optionId required and belongs to poll; 404 if poll or option not found

---

## Phase 3 — Flutter project shell

- [x] **3.1** Create Flutter project in repo root or in `frontend/` (e.g. `flutter create .` or `flutter create frontend`)
- [x] **3.2** Add folder structure under `lib/`: `core/`, `core/api/`, `models/`, `services/`, `screens/`, `widgets/`, `providers/`, `utils/`
- [x] **3.3** Add `lib/core/api/endpoints.dart` — path constants (`/polls`, `/polls/:id`, `/polls/:id/vote`)
- [x] **3.4** Add `lib/core/api/api_client.dart` — base URL (configurable), get/post/delete; JSON encode/decode; on non-2xx parse error body and throw or return error message; handle network errors
- [x] **3.5** Add `lib/models/option.dart` — Option class with id, pollId, text, votesCount; fromJson
- [x] **3.6** Add `lib/models/poll.dart` — Poll class with id, question, createdAt, createdBy, options (List<Option>); fromJson
- [x] **3.7** Add `lib/services/poll_service.dart` — getAllPolls(), getPoll(id), createPoll(question, options, [createdBy]), deletePoll(id), vote(pollId, optionId) using api_client
- [x] **3.8** Add `provider` (or equivalent) to `pubspec.yaml`; create `lib/providers/poll_provider.dart` — state for polls list and current poll; methods that call PollService and notifyListeners

---

## Phase 4 — Flutter UI: list & detail

- [x] **4.1** Set up `main.dart`: MaterialApp, theme, routes; home = poll list screen
- [x] **4.2** Create `lib/widgets/poll_card.dart` — displays question (and maybe date); tappable
- [x] **4.3** Create `lib/screens/poll_list_screen.dart` — AppBar "QuickPoll", ListView of PollCards from provider, FAB "Create poll" → navigate to create screen; on tap card → navigate to detail with poll id
- [x] **4.4** Create `lib/screens/poll_detail_screen.dart` — show question; list options with text and vote count; "Vote" button per option (or single choice + "Submit vote"); Back button
- [x] **4.5** Wire PollProvider: load polls on list screen init; load single poll when opening detail; use real API base URL (e.g. localhost:3000 for web)

---

## Phase 5 — Flutter create poll

- [x] **5.1** Add `lib/utils/validators.dart` — e.g. non-empty string, at least 2 non-empty options
- [x] **5.2** Create `lib/screens/create_poll_screen.dart` — TextField for question; dynamic list of option fields (add/remove); validate before submit; Create button
- [x] **5.3** On submit: call provider.createPoll (or PollService then provider.loadPolls); show error in SnackBar if fail; on success navigate to list or to new poll detail and refresh list

---

## Phase 6 — Flutter vote & delete

- [x] **6.1** On poll detail, when user taps "Vote" for an option: call provider.vote(pollId, optionId) or PollService.vote; refresh poll (e.g. provider.loadPoll(id)) to show updated counts
- [x] **6.2** Add Delete button on poll detail (or on list card); show confirmation dialog
- [x] **6.3** On confirm: call provider.deletePoll(id) or PollService.deletePoll; pop to list and refresh list; show SnackBar on error

---

## Phase 7 — Polish

- [x] **7.1** Loading: show loading indicator while fetching polls or single poll
- [x] **7.2** Empty state: when poll list is empty, show message (e.g. "No polls yet. Create one!")
- [x] **7.3** Errors: SnackBar or inline text for API/network errors; avoid blank screen
- [x] **7.4** Optional: result bar widget (vote count as bar or percentage) on poll detail
- [x] **7.5** README: how to run backend (`npm install`, `npx prisma migrate dev`, `npm run dev`) and Flutter (`flutter pub get`, `flutter run -d chrome`); note base URL if different from default

---

## Done

When all items are checked, the app should: create polls with options, list polls, open poll detail, vote, see updated counts, delete polls, and handle errors and loading states.
