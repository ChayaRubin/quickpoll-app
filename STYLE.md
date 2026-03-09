# QuickPoll — Design & Style Guide

This document defines the visual design system for QuickPoll. Use it for UI implementation (Flutter) and any mockups or assets.

---

## Design Style

- **Overall:** Modern startup app
- **UI:** Clean, minimalistic, professional
- **Components:** Rounded cards, soft shadows, smooth spacing
- **Feel:** Friendly design

---

## Color Palette

| Role        | Hex       | Usage                          |
| ----------- | --------- | ------------------------------ |
| **Primary** | `#6366F1` | Indigo — CTAs, selected state, accents |
| **Secondary** | `#8B5CF6` | Purple — secondary actions, gradients |
| **Accent**  | `#22C55E` | Green — success, submit, confirm |
| **Background** | `#F8FAFC` | Very light gray — app background |
| **Cards**   | `#FFFFFF` | White — cards, surfaces         |
| **Text**    | `#0F172A` | Dark slate — primary text      |

Use primary for selected options and main buttons; accent (green) for "Submit Vote" and positive actions.

---

## Typography

- **Font family:** Modern mobile font similar to **Inter** (e.g. Inter, SF Pro, or Roboto on Android).
- Prefer clear hierarchy: title, body, caption; keep line height and letter spacing comfortable for mobile.

---

## Layout & Components

- **Rounded corners** on cards and buttons (e.g. 12–16px radius).
- **Soft shadows** for cards (e.g. subtle elevation, no harsh edges).
- **Consistent spacing** — use an 8px grid (8, 16, 24, 32) for padding and gaps.
- **Clean layout** — avoid clutter; generous whitespace.

---

## Screen 1 — Poll List

- **Title:** "QuickPoll" (app bar or header).
- **Content:** List of poll cards.
  - **Poll card example:** "Favorite Programming Language?"
  - Each card shows:
    - Question text
    - Vote count
    - Poll status
    - Small icons
  - Cards: white (`#FFFFFF`), rounded, soft shadow.
- **FAB:** Floating "+" button for creating a new poll (primary color).
- **Bottom navigation bar** with icons and labels:
  - Home
  - Polls
  - Activity
  - Profile

---

## Screen 2 — Vote Screen

- **Question:** "Favorite Programming Language?" (prominent at top).
- **Options:** Shown as selectable cards:
  - Python
  - JavaScript
  - Java
  - C++
- **Selection:** Selected option highlighted with **primary color** (e.g. border or fill).
- **CTA:** Large green button at the bottom: **"Submit Vote"** (accent `#22C55E`).

---

## Screen 3 — Poll Results

- **Title:** "Poll Results".
- **Chart:** Colorful **pie chart** of the results.
  - Example distribution:
    - JavaScript 40%
    - Python 35%
    - Java 15%
    - C++ 10%
- **List:** Below the chart, a list of options with vote counts (and optionally percentages).
- Same card and spacing style as other screens.

---

## Design Requirements Summary

- Clean layout
- Modern mobile UI
- Rounded corners on cards and buttons
- Soft shadows for depth
- Consistent spacing (8px grid)
- Professional product design
- Friendly, approachable feel

---

## Implementation Notes (Flutter)

- **Theme:** Define `ThemeData` with `colorScheme` using the palette above; set `canvasColor` or scaffold background to `#F8FAFC`.
- **Cards:** `Card` or `Container` with `borderRadius: 12–16`, `boxShadow` with soft blur.
- **Buttons:** Primary for main actions; green for "Submit Vote"; rounded corners.
- **Bottom nav:** Use `NavigationBar` (Material 3) or `BottomNavigationBar` with 4 items: Home, Polls, Activity, Profile.
- **Charts:** Use a package such as `fl_chart` or `pie_chart` for the results pie chart; use primary, secondary, accent, and one more distinct color for slices.
