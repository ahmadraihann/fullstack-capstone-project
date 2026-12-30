# GiftLink — JavaScript Full Stack Capstone Project

GiftLink connects people who want to give away household items with people who enjoy recycling and finding free items.

## Architecture

- `giftlink-backend` — Node.js/Express REST API on port 3060, MongoDB (`giftdb`) for storage, JWT authentication.
- `giftlink-frontend` — React client with landing page (`public/home.html`), main listings page, details page, search page, register/login/profile pages.
- `sentiment` — Express microservice that performs sentiment analysis using the `natural` npm package.

## API endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/gifts` | List all gifts |
| GET | `/api/gifts/:id` | Get gift details by id |
| POST | `/api/gifts` | Add a gift |
| GET | `/api/search` | Search gifts by name, category, condition, age_years |
| POST | `/api/auth/register` | Register a user |
| POST | `/api/auth/login` | Log in a user |
| PUT | `/api/auth/update` | Update user profile (email header required) |

## Local development

```bash
# backend
cd giftlink-backend
npm install
cp .env.sample .env   # set MONGO_URL and JWT_SECRET
npm start

# seed database
cd util/import-mongo
npm install
npm start

# frontend
cd giftlink-frontend
npm install
echo "REACT_APP_BACKEND_URL=http://localhost:3060" > .env
npm start
```

## CI/CD

GitHub Actions workflow `.github/workflows/main.yml` runs JSHint on the backend JavaScript files and builds the React client on every push or pull request to `main`.
