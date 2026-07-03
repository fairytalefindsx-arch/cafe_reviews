# Café Reviewer

A mobile-friendly form for filling in café reviews on an iPad, saving them to a
database, with a simple list view to read them back.

## Stack

- Rails 8, Ruby 3.3+
- SQLite in development, PostgreSQL in production
- Tailwind CSS (via the `tailwindcss-rails` gem)
- HTTP Basic Auth everywhere except development/test, so reviews aren't
  publicly readable once deployed

## Local setup

```bash
bundle install
bin/rails db:setup   # creates the dev database and runs migrations
bin/dev              # starts Rails + the Tailwind watcher
```

Visit http://localhost:3000. Fill in a review from an iPad (or resize your
browser to a portrait tablet width) to see the intended layout.

Ratings, ordering method, and "would you return" are all tap targets — no
typing required except for the café name, location, date, notes, and pricing.

## Deploying to Fly.io

This app is set up to run its primary database on Postgres in production
(SQLite locally). `fly.toml` and the `Dockerfile` are already configured for a
generic Fly deploy.

1. **Install flyctl and log in** (if you haven't already):

   ```bash
   curl -L https://fly.io/install.sh | sh
   fly auth login
   ```

2. **Create the app** (first time only), under the `roll-with-it` org. The app
   name in `fly.toml` is `cafe-reviewer` — change it there (and below) if that
   name is taken:

   ```bash
   fly apps create cafe-reviewer --org roll-with-it
   ```

3. **Create a Postgres cluster and attach it.** This sets the `DATABASE_URL`
   secret on the app automatically:

   ```bash
   fly postgres create --name cafe-reviewer-db --org roll-with-it
   fly postgres attach cafe-reviewer-db --app cafe-reviewer
   ```

4. **Set the Rails master key** so credentials can be decrypted in production:

   ```bash
   fly secrets set RAILS_MASTER_KEY=$(cat config/master.key)
   ```

5. **Set a login for the app.** Outside of development/test, every page
   requires HTTP Basic Auth so reviews aren't publicly readable — pick your
   own username/password:

   ```bash
   fly secrets set BASIC_AUTH_USER=youruser BASIC_AUTH_PASSWORD=yourpassword
   ```

   This must be set before the first deploy — without it, every request in
   production raises an error rather than falling back to an open app.

6. **Deploy:**

   ```bash
   fly deploy
   ```

   The Docker entrypoint runs `bin/rails db:prepare` on boot, which creates
   the Postgres database and runs migrations automatically the first time it
   starts.

7. **Open the app:**

   ```bash
   fly open
   ```

### Notes

- Solid Cache/Queue/Cable use local SQLite files inside the container. That
  data is disposable (cache and job state, not review data) and is recreated
  automatically on each deploy — no volume is required for this app.
- Review data lives in the attached Fly Postgres cluster, so it persists
  across deploys and machine restarts.
- Your browser will prompt for the `BASIC_AUTH_USER` / `BASIC_AUTH_PASSWORD`
  credentials the first time you visit the deployed app.
