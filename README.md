# JanSolve — Civic & Community Problem-Solving Platform

**JanSolve** connects residents of small cities and towns with peer contributors and verified domain experts to report, solve, and track local issues across **Weather**, **Tsunami & Disaster**, **Road & Transport**, **Electricity & Power**, **Education**, **AI Awareness**, **Water & Sanitation**, and **Healthcare**.

## Key Features

- **Problem Reporting & Filtering**: Submit problems for existing cities/towns or add new small towns dynamically; filter by category, status (`open`, `in_progress`, `solved`), urgency, city, and search text.
- **Citizen & Expert Solutions**: Both community members and verified domain experts can post solutions with step-by-step action checklists, upvote helpful fixes, and mark accepted solutions as **Solved**.
- **1–5 Star Solution Ratings**: Rate any solution from 1 to 5 stars with optional feedback; user profiles show overall star ratings, 5★–1★ distribution, and Bayesian weighted reputation scores.
- **Self & Public User Profiles**: View your own profile (`My Profile`) or inspect any citizen/expert profile with **Daily (14-day)** and **Monthly (6-month)** activity charts + data tables, today/this-month counters, problems submitted, solutions given, and solved counts.
- **City & Town Analytics Dashboard**: Track how many problems each city/town has reported, how many are solved, resolution percentage, top problem category, and Civic Health Grade.
- **Responsive & Accessible UI**: Built with modern CSS (`@container` queries, fluid typography, light/dark `color-scheme`), native `<dialog>` modals, semantic landmarks, and responsive stacked data tables.

## Tech Stack

- **Frontend**: React 19, Vite, HTML5, CSS3 (Container Queries, `light-dark()`), JavaScript
- **Backend**: Node.js, Express.js (`server/`)
- **Database**: MySQL 8 (`database/schema.sql`, `database/seed.sql`, `mysql2/promise`) with automatic zero-config `node:sqlite` fallback (`DB_CLIENT=auto`) when no local MySQL instance is running
- **Analytics Engine**: C++17 (`cpp/jansolve_engine.cpp`) computing City Civic Health & Urgency Index and Bayesian Star Reputation, invoked from Node.js via `server/services/cppEngineBridge.js` (with an automatic JS parity fallback if the C++ binary is not yet compiled)

## Quick Start

1. **Install dependencies**:
   ```sh
   npm install
   npm --prefix client install
   ```

2. **(Optional) Compile the C++17 analytics binary**:
   ```sh
   g++ -std=c++17 -O2 cpp/jansolve_engine.cpp -o cpp/jansolve_engine.exe
   ```

3. **(Optional) Configure MySQL**:
   Copy `.env.example` to `.env`, set `DB_CLIENT=mysql` and your MySQL credentials, then run:
   ```sh
   npm run db:init-mysql
   ```
   With `DB_CLIENT=auto` (default), JanSolve automatically uses MySQL when available or falls back to Node's built-in SQLite database (`data/jansolve.sqlite`).

4. **Build & Run**:
   ```sh
   npm run build
   npm start
   ```
   Or run backend + Vite dev server concurrently:
   ```sh
   npm run dev
   ```

5. **Run API & Database Integration Tests**:
   ```sh
   npm test
   ```
