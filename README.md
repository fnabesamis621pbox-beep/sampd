# SAPMS — Deploying to Render.com (Free)

This is the **deployment-ready** version of your SAPMS app. It's identical
to the local version, except it talks to **PostgreSQL** instead of MySQL,
because that's what's available for free on Render.

## Why this folder is different from your local `/sapms` folder

| | Local version (`/sapms`) | Deploy version (`/sapms-deploy`) |
|---|---|---|
| Database | MySQL | PostgreSQL |
| Driver | `mysql-connector-python` | `psycopg2-binary` |
| Config | `.env` with DB_HOST/USER/PASSWORD | `DATABASE_URL` (one string, auto-set by Render) |
| Run command | `python app.py` | `gunicorn app:app` (production server) |

Everything else — HTML, CSS, JS, the API endpoints, the at-risk logic — is
**exactly the same.**

## Step-by-Step: Deploy for Free

### 1. Create a free Render account
Go to **render.com** and sign up (you can use GitHub or just email).

### 2. Put this project on GitHub
Render deploys from a GitHub repo, so:
1. Create a free GitHub account at **github.com** if you don't have one
2. Create a new repository (e.g. `sapms-demo`)
3. Upload all the files from this `sapms-deploy` folder into it
   (GitHub's website lets you drag-and-drop files directly — no command line needed)

### 3. Create the database on Render
1. On the Render dashboard, click **New +** → **PostgreSQL**
2. Name it `sapms-db`, choose the **Free** plan, click **Create Database**
3. Wait ~1 minute for it to spin up
4. On the database's page, find **"Connect"** → copy the **PSQL Command**
   shown there (it looks like `PGPASSWORD=... psql -h ... -U ... sapms_db`)

### 4. Load your schema into it
Render's database page has an **"Connect"** tab with a web-based shell option,
or you can run the PSQL command from step 3 in your own Command Prompt
(you'll need PostgreSQL's `psql` tool installed, or use Render's online shell).
Paste in the entire contents of `schema.sql` and run it.

### 5. Create the web service
1. Render dashboard → **New +** → **Web Service**
2. Connect your GitHub repo (`sapms-demo`)
3. Render will likely auto-detect the `render.yaml` file and configure
   everything automatically (build command, start command, and linking
   the database). If it asks manually, set:
   - **Build Command:** `pip install -r requirements.txt`
   - **Start Command:** `gunicorn app:app`
   - **Plan:** Free
4. Under **Environment Variables**, make sure `DATABASE_URL` is linked to
   your `sapms-db` database (Render does this automatically if it detects
   `render.yaml`)
5. Click **Create Web Service**

### 6. Wait for the build (2-5 minutes)
Render will install your dependencies and start the app. You'll see build
logs streaming live. When it says **"Live"** at the top, you're done.

### 7. Visit your live URL
Render gives you a free URL like:
```
https://sapms-demo.onrender.com
```
This is now a **real, public website** — anyone with the link can open it,
add students, and see it update live, exactly like your local version.

## ⚠️ Free Tier Limitations (good to know for a demo)

- The free web service **goes to sleep** after 15 minutes of no traffic.
  The first visit after sleeping takes ~30-50 seconds to "wake up" — totally
  fine for showing a client, just give it a moment.
- The free PostgreSQL database **expires after 30 days** unless you upgrade.
  For a portfolio demo this is usually fine — just know you may need to
  recreate it monthly, or upgrade later for a permanent client project.
- No custom domain on the free tier (you get `*.onrender.com`), but that's
  perfectly normal and professional-looking for a portfolio piece.

## Updating your live site later

Any time you push new changes to your GitHub repo, Render automatically
rebuilds and redeploys — you don't need to repeat the setup steps.
