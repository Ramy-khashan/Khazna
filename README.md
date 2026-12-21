# Khazna

Personal finance: accounts, income and expenses, budgets and savings goals, with every user's data kept private. Flutter app, NestJS API and an Angular dashboard.

> Personal portfolio project by **Ramy Khashan** (Flutter · NestJS · Angular). Built to show a complete product: mobile app, REST API and admin dashboard.

## What's inside

| Part | Folder | Stack |
|---|---|---|
| App | `mobile_flutter/` | Flutter (existing Khazna app) |
| API | `backend_nestjs/` | NestJS · TypeORM · PostgreSQL · JWT |
| Dashboard | `admin_angular/` | Angular · signals |

## Features

- Accounts: cash, bank, wallet, card, with currency and balance
- Income / expense categories with icon and color
- Transactions linked to an account and a category
- Weekly or monthly budgets per category
- Savings goals with target and progress
- Strict data isolation: users only ever see their own records (tested)

## Architecture

```mermaid
flowchart LR
  A[Flutter app] -->|REST + JWT| B[NestJS API]
  C[Angular dashboard] -->|REST + JWT| B
  B --> D[(PostgreSQL)]
```

## Getting started

### 1. API (NestJS + PostgreSQL)

```bash
cd backend_nestjs
docker compose up -d          # PostgreSQL on :5432 (or use your own)
cp .env.example .env          # then change JWT_SECRET and ADMIN_PASSWORD
npm install
npm run start:dev             # http://localhost:3003/api/v1
```

Swagger docs: http://localhost:3003/docs · The first admin is created from `ADMIN_EMAIL` / `ADMIN_PASSWORD`.

### 2. Admin dashboard (Angular)

```bash
cd admin_angular
npm install
npm start                     # http://localhost:4200
```

Sign in with the admin account from the API `.env`. The API URL is in `src/environments/environment.ts`.

### 3. App (Flutter)

The existing Khazna app is in `mobile_flutter/`. Next step: add sign-in and sync local data with this API.

## API resources

| Resource | Endpoint | Read | Create | Update / delete |
|---|---|---|---|---|
| Accounts | `/api/v1/accounts` | Signed-in users (own records only, admins see all) | Signed-in users | Admin, User |
| Categories | `/api/v1/categories` | Signed-in users (own records only, admins see all) | Signed-in users | Admin, User |
| Transactions | `/api/v1/transactions` | Signed-in users (own records only, admins see all) | Signed-in users | Admin, User |
| Budgets | `/api/v1/budgets` | Signed-in users (own records only, admins see all) | Signed-in users | Admin, User |
| Savings goals | `/api/v1/savings-goals` | Signed-in users (own records only, admins see all) | Signed-in users | Admin, User |

Plus `/api/v1/auth` (register, login, me) and `/api/v1/users` (admins).

## Roadmap

**Milestone 1 · Foundation (done in this scaffold)**
- [x] API: auth, accounts, categories, transactions, budgets, savings goals, per-user scoping
- [x] Dashboard: CRUD pages

**Milestone 2 · Money logic**
- [ ] Update account balance inside a database transaction when a transaction is added, edited or deleted
- [ ] Transfers between accounts
- [ ] Monthly summary endpoint (income, expenses, by category)

**Milestone 3 · Connect the app**
- [ ] Offline-first sync between the Flutter app and the API
- [ ] Charts for spending by category and month
- [ ] Budget alerts (push)

**Milestone 4 · Polish**
- [ ] Export to CSV / PDF
- [ ] Biometric lock
- [ ] Deploy and publish

## Portfolio checklist

- [ ] Figma design linked in `design_figma/README.md`
- [ ] Screenshots and demo video in `media/`
- [ ] Dashboard deployed (Vercel / Netlify / Firebase Hosting) and linked here
- [ ] API deployed (any Node host with a free tier) and linked here
- [ ] APK or Play internal-testing link
- [ ] Added to Upwork, Freelancer and Khamsat portfolios
