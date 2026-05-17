# 🎓 ProfMatch — Ontario Research Professor Finder

A production-ready web application connecting Ontario undergraduate and graduate students with research professors across 11 universities.

**Live features:** University grid · Field browser · Smart search with autocomplete · Professor cards · Pagination · Department filters · Accepting-students filter · Mobile-responsive · University-themed UI

---

## 🚀 Deploy in 15 Minutes

### Step 1 — Create a Supabase Project

1. Go to [app.supabase.com](https://app.supabase.com) and sign in (free account)
2. Click **New Project**, choose a name (e.g. `profmatch`), set a database password, pick **Canada (Central)** region
3. Wait ~2 minutes for provisioning
4. Go to **Project Settings → API**
5. Copy your **Project URL** and **anon public** key — you'll need these shortly

### Step 2 — Run the Database Migrations

In your Supabase project, go to **SQL Editor** and run each file in order:

1. Paste and run `supabase/migrations/001_initial_schema.sql`
2. Paste and run `supabase/migrations/002_seed_universities_fields.sql`
3. Paste and run `supabase/migrations/003_seed_professors.sql`

Each file should say "Success" with no errors. This creates:
- Tables: `universities`, `research_fields`, `professors`, `professor_research_fields`, `research_interests`
- A denormalized view `professors_full` for fast querying
- A `search_professors()` RPC function used by the frontend
- Row-level security policies (public read, no anonymous writes)
- ~80 sample professors across all 11 universities

### Step 3 — Clone and Configure the App

```bash
git clone <your-repo-url>
cd profmatch
npm install

# Set up environment variables
cp .env.example .env.local
```

Edit `.env.local`:
```
VITE_SUPABASE_URL=https://your-project-id.supabase.co
VITE_SUPABASE_ANON_KEY=your-anon-public-key-here
```

### Step 4 — Run Locally

```bash
npm run dev
# → http://localhost:5173
```

### Step 5 — Deploy to Vercel (recommended)

```bash
npm install -g vercel
vercel
```

When prompted:
- Framework: **Vite**
- Build command: `npm run build`
- Output directory: `dist`

Add environment variables in Vercel dashboard → Settings → Environment Variables:
```
VITE_SUPABASE_URL     = https://your-project-id.supabase.co
VITE_SUPABASE_ANON_KEY = your-anon-public-key
```

**Or connect via GitHub:** Push to GitHub → Import in [vercel.com/new](https://vercel.com/new) → add env vars → deploy.

### Deploy to Netlify (alternative)

```bash
npm run build
# Drag and drop the `dist/` folder to netlify.com/drop
```

Or via CLI:
```bash
npm install -g netlify-cli
netlify deploy --prod --dir=dist
```

Add env vars in Netlify dashboard → Site settings → Environment variables.

---

## 📁 Project Structure

```
profmatch/
├── public/
│   └── favicon.svg
├── src/
│   ├── components/
│   │   ├── Navbar.jsx           # Sticky nav, university-themed
│   │   ├── UniversityCard.jsx   # Home grid cards
│   │   ├── ProfessorCard.jsx    # Professor result cards
│   │   ├── SearchBar.jsx        # Search with autocomplete dropdown
│   │   ├── FieldGrid.jsx        # Browse-by-field UI
│   │   ├── Pagination.jsx       # Page controls
│   │   ├── EmptyState.jsx       # No results UI
│   │   ├── Skeletons.jsx        # Loading placeholders
│   │   └── Footer.jsx
│   ├── hooks/
│   │   └── useData.js           # All data-fetching hooks
│   ├── lib/
│   │   ├── supabase.js          # Supabase client + query helpers
│   │   └── constants.js         # Colours, config
│   ├── pages/
│   │   ├── HomePage.jsx         # University selection grid
│   │   ├── UniversityPage.jsx   # Search + results for one university
│   │   └── NotFoundPage.jsx
│   ├── styles/
│   │   └── index.css            # Tailwind + custom animations
│   ├── App.jsx                  # Router
│   └── main.jsx                 # Entry point
├── supabase/
│   └── migrations/
│       ├── 001_initial_schema.sql
│       ├── 002_seed_universities_fields.sql
│       └── 003_seed_professors.sql
├── .env.example
├── index.html
├── package.json
├── tailwind.config.js
├── vite.config.js
├── vercel.json
└── netlify.toml
```

---

## 🗄️ Database Schema

```
universities          research_fields
─────────────         ───────────────
id (UUID PK)          id (UUID PK)
slug                  name
name                  slug
short_name            emoji
abbreviation          category
city                  description
color_primary
color_secondary
color_text
professor_count

professors                        professor_research_fields
──────────                        ─────────────────────────
id (UUID PK)                      professor_id → professors
university_id → universities      research_field_id → research_fields
first_name / last_name            is_primary (bool)
full_name (generated)
initials (generated)              research_interests
department                        ──────────────────
email                             id (UUID PK)
profile_url                       professor_id → professors
accepting_students (bool)         interest (text)
student_level
```

**View:** `professors_full` joins all tables into one row per professor with research fields and interests as JSON arrays.

**RPC:** `search_professors(university_slug, field_slug, query, department, accepting_only, limit, offset)` — full server-side filtering + pagination.

---

## ➕ Adding More Professors

In Supabase SQL Editor:

```sql
DO $$
DECLARE
  uni_id UUID;
  prof_id UUID;
  field_id UUID;
BEGIN
  SELECT id INTO uni_id FROM universities WHERE slug = 'waterloo';
  SELECT id INTO field_id FROM research_fields WHERE slug = 'neuroscience';

  INSERT INTO professors (university_id, first_name, last_name, department, email, profile_url, accepting_students)
  VALUES (uni_id, 'Jane', 'Smith', 'Department of Biology', 'j.smith@uwaterloo.ca', 'https://uwaterloo.ca/biology/smith', TRUE)
  RETURNING id INTO prof_id;

  INSERT INTO professor_research_fields VALUES (prof_id, field_id, TRUE);

  INSERT INTO research_interests (professor_id, interest)
  VALUES (prof_id, 'synaptic plasticity'), (prof_id, 'brain imaging');

  UPDATE universities SET professor_count = professor_count + 1 WHERE id = uni_id;
END $$;
```

---

## 🎨 Adding a University Theme

Each university has colours stored in the `universities` table. To change them:

```sql
UPDATE universities
SET color_primary = '#002452', color_secondary = '#e6eaf2', color_text = '#ffffff'
WHERE slug = 'queens';
```

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Frontend | React 18 + Vite |
| Styling | Tailwind CSS 3 |
| Routing | React Router v6 |
| Backend / DB | Supabase (PostgreSQL) |
| Search | Supabase RPC (SQL function) |
| Hosting | Vercel or Netlify |
| Fonts | Google Fonts (DM Sans + Playfair Display) |

---

## 🔒 Security Notes

- The Supabase **anon key** is safe to expose in the frontend — it's designed for public use
- Row-level security is enabled on all tables: public read only, no anonymous writes
- Never commit `.env.local` to git (it's in `.gitignore`)
- To allow admin edits, create a Supabase Edge Function or use the Supabase dashboard directly

---

## 📈 Scaling Beyond Sample Data

The database and search function are designed to scale. When you have real professor data:

1. Use Supabase's **CSV import** feature for bulk inserts
2. The `search_professors` RPC uses indexes on `university_id`, `department`, and full-text search
3. For 10,000+ professors, add `pg_trgm` extension for better ILIKE performance:
   ```sql
   CREATE EXTENSION pg_trgm;
   CREATE INDEX idx_professors_name_trgm ON professors USING gin(full_name gin_trgm_ops);
   ```

---

*ProfMatch is not affiliated with any university. Professor data in the seed file is fictional.*
