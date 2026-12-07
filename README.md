# MediaMatcher

A movie discovery and recommendation app built with **Streamlit**, **The Movie Database (TMDB) API**, and **PostgreSQL**.

MediaMatcher lets users create accounts, set movie preferences, discover films, and save favourites.

## Features

- Movie discovery powered by TMDB
- Preference-based recommendations
- User accounts with salted PBKDF2-SHA256 password hashing
- Saved favourites
- PostgreSQL-backed user and preference data

## Tech stack

- Python
- Streamlit
- TMDB API
- PostgreSQL
- psycopg2

## Project structure

| File | Purpose |
| --- | --- |
| `app.py` | Streamlit interface and movie discovery/recommendation flow |
| `database.py` | PostgreSQL connection, schema initialization, account and favourites helpers |
| `schema.sql` | PostgreSQL table definitions for manual setup |
| `requirements.txt` | Python dependencies |

## Run locally

1. Install Python 3.10 or newer.
2. Install dependencies:

   ```bash
   pip install -r requirements.txt
   ```

3. Create `.streamlit/secrets.toml`:

   ```toml
   TMDB_API_KEY = "your_tmdb_api_key"

   [postgresql]
   host = "your-postgres-host"
   port = 5432
   user = "your-database-user"
   password = "your-database-password"
   database = "your-database-name"
   sslmode = "require"
   ```

4. Start the app:

   ```bash
   streamlit run app.py
   ```

The application creates the `users` and `favourites` tables on startup. The included `schema.sql` is provided for reference or manual database setup.

## Deploy

For Streamlit Community Cloud:

1. Push the project to a GitHub repository.
2. Create an app at [Streamlit Community Cloud](https://share.streamlit.io/), selecting this repository, its branch, and `app.py`.
3. Add `TMDB_API_KEY` and the `[postgresql]` connection section under the app's **Secrets** settings.
4. Deploy and review the app logs if startup fails.

## Security

- Keep API keys, database credentials, and `.streamlit/secrets.toml` out of version control.
- Rotate any credential that has ever been committed or exposed.
- Passwords for newly created accounts are stored as PBKDF2-SHA256 hashes; plaintext passwords are not stored.
