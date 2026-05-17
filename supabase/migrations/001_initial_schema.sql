-- ============================================================
-- ProfMatch Database Schema
-- Migration: 001_initial_schema.sql
-- Run this in: Supabase Dashboard → SQL Editor
-- ============================================================

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ============================================================
-- TABLE: universities
-- ============================================================
CREATE TABLE IF NOT EXISTS universities (
  id           UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  slug         TEXT UNIQUE NOT NULL,           -- e.g. "waterloo"
  name         TEXT NOT NULL,                  -- e.g. "University of Waterloo"
  short_name   TEXT NOT NULL,                  -- e.g. "Waterloo"
  abbreviation TEXT NOT NULL,                  -- e.g. "UW"
  city         TEXT NOT NULL,
  province     TEXT NOT NULL DEFAULT 'ON',
  website_url  TEXT,
  color_primary   TEXT NOT NULL DEFAULT '#4f8ef7',
  color_secondary TEXT NOT NULL DEFAULT '#e8f0fe',
  color_text      TEXT NOT NULL DEFAULT '#ffffff', -- text color ON primary bg
  professor_count INTEGER DEFAULT 0,
  created_at   TIMESTAMPTZ DEFAULT NOW(),
  updated_at   TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================================
-- TABLE: research_fields
-- ============================================================
CREATE TABLE IF NOT EXISTS research_fields (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name        TEXT UNIQUE NOT NULL,            -- e.g. "Neuroscience"
  slug        TEXT UNIQUE NOT NULL,            -- e.g. "neuroscience"
  emoji       TEXT DEFAULT '🔬',
  description TEXT,
  category    TEXT,                            -- e.g. "Biology", "Medicine", "Computing"
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================================
-- TABLE: professors
-- ============================================================
CREATE TABLE IF NOT EXISTS professors (
  id               UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  university_id    UUID NOT NULL REFERENCES universities(id) ON DELETE CASCADE,
  first_name       TEXT NOT NULL,
  last_name        TEXT NOT NULL,
  full_name        TEXT GENERATED ALWAYS AS ('Dr. ' || first_name || ' ' || last_name) STORED,
  initials         TEXT GENERATED ALWAYS AS (LEFT(first_name,1) || LEFT(last_name,1)) STORED,
  department       TEXT NOT NULL,
  email            TEXT,
  profile_url      TEXT,
  bio              TEXT,
  office           TEXT,
  phone            TEXT,
  accepting_students BOOLEAN DEFAULT TRUE,
  student_level    TEXT DEFAULT 'both',         -- 'undergrad', 'grad', 'both'
  created_at       TIMESTAMPTZ DEFAULT NOW(),
  updated_at       TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================================
-- TABLE: professor_research_fields (many-to-many junction)
-- ============================================================
CREATE TABLE IF NOT EXISTS professor_research_fields (
  professor_id       UUID NOT NULL REFERENCES professors(id) ON DELETE CASCADE,
  research_field_id  UUID NOT NULL REFERENCES research_fields(id) ON DELETE CASCADE,
  is_primary         BOOLEAN DEFAULT FALSE,  -- TRUE = main field, FALSE = secondary
  PRIMARY KEY (professor_id, research_field_id)
);

-- ============================================================
-- TABLE: research_interests (free-text keywords per professor)
-- ============================================================
CREATE TABLE IF NOT EXISTS research_interests (
  id           UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  professor_id UUID NOT NULL REFERENCES professors(id) ON DELETE CASCADE,
  interest     TEXT NOT NULL,
  created_at   TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================================
-- INDEXES for performance
-- ============================================================
CREATE INDEX IF NOT EXISTS idx_professors_university    ON professors(university_id);
CREATE INDEX IF NOT EXISTS idx_prf_professor           ON professor_research_fields(professor_id);
CREATE INDEX IF NOT EXISTS idx_prf_field               ON professor_research_fields(research_field_id);
CREATE INDEX IF NOT EXISTS idx_interests_professor     ON research_interests(professor_id);
CREATE INDEX IF NOT EXISTS idx_professors_last_name    ON professors(last_name);
-- Full-text search index
CREATE INDEX IF NOT EXISTS idx_professors_fts ON professors
  USING gin(to_tsvector('english', coalesce(first_name,'') || ' ' || coalesce(last_name,'') || ' ' || coalesce(department,'')));

-- ============================================================
-- VIEWS
-- ============================================================

-- professors_full: denormalized view for easy querying
CREATE OR REPLACE VIEW professors_full AS
SELECT
  p.id,
  p.university_id,
  u.slug        AS university_slug,
  u.name        AS university_name,
  u.short_name  AS university_short,
  u.abbreviation,
  u.color_primary,
  u.color_secondary,
  u.color_text,
  p.first_name,
  p.last_name,
  p.full_name,
  p.initials,
  p.department,
  p.email,
  p.profile_url,
  p.bio,
  p.office,
  p.phone,
  p.accepting_students,
  p.student_level,
  p.created_at,
  -- Aggregate research fields as JSON array
  COALESCE(
    json_agg(DISTINCT jsonb_build_object(
      'id',   rf.id,
      'name', rf.name,
      'slug', rf.slug,
      'emoji',rf.emoji,
      'is_primary', prf.is_primary
    )) FILTER (WHERE rf.id IS NOT NULL),
    '[]'
  ) AS research_fields,
  -- Aggregate free-text interests as JSON array
  COALESCE(
    json_agg(DISTINCT ri.interest) FILTER (WHERE ri.interest IS NOT NULL),
    '[]'
  ) AS research_interests
FROM professors p
JOIN universities u ON u.id = p.university_id
LEFT JOIN professor_research_fields prf ON prf.professor_id = p.id
LEFT JOIN research_fields rf ON rf.id = prf.research_field_id
LEFT JOIN research_interests ri ON ri.professor_id = p.id
GROUP BY p.id, u.id;

-- ============================================================
-- ROW LEVEL SECURITY (public read, no anonymous writes)
-- ============================================================
ALTER TABLE universities           ENABLE ROW LEVEL SECURITY;
ALTER TABLE research_fields        ENABLE ROW LEVEL SECURITY;
ALTER TABLE professors             ENABLE ROW LEVEL SECURITY;
ALTER TABLE professor_research_fields ENABLE ROW LEVEL SECURITY;
ALTER TABLE research_interests     ENABLE ROW LEVEL SECURITY;

-- Public can read everything
CREATE POLICY "Public read universities"            ON universities            FOR SELECT USING (true);
CREATE POLICY "Public read research_fields"         ON research_fields         FOR SELECT USING (true);
CREATE POLICY "Public read professors"              ON professors              FOR SELECT USING (true);
CREATE POLICY "Public read prof_research_fields"    ON professor_research_fields FOR SELECT USING (true);
CREATE POLICY "Public read research_interests"      ON research_interests      FOR SELECT USING (true);

-- ============================================================
-- FUNCTIONS
-- ============================================================

-- Auto-update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER universities_updated_at BEFORE UPDATE ON universities
  FOR EACH ROW EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER professors_updated_at BEFORE UPDATE ON professors
  FOR EACH ROW EXECUTE FUNCTION update_updated_at();

-- Search function: full-text + field filter
CREATE OR REPLACE FUNCTION search_professors(
  p_university_slug TEXT DEFAULT NULL,
  p_field_slug      TEXT DEFAULT NULL,
  p_query           TEXT DEFAULT NULL,
  p_department      TEXT DEFAULT NULL,
  p_accepting_only  BOOLEAN DEFAULT FALSE,
  p_limit           INTEGER DEFAULT 9,
  p_offset          INTEGER DEFAULT 0
)
RETURNS TABLE (
  id                UUID,
  university_id     UUID,
  university_slug   TEXT,
  university_name   TEXT,
  university_short  TEXT,
  abbreviation      TEXT,
  color_primary     TEXT,
  color_secondary   TEXT,
  color_text        TEXT,
  first_name        TEXT,
  last_name         TEXT,
  full_name         TEXT,
  initials          TEXT,
  department        TEXT,
  email             TEXT,
  profile_url       TEXT,
  bio               TEXT,
  accepting_students BOOLEAN,
  student_level     TEXT,
  research_fields   JSON,
  research_interests JSON,
  total_count       BIGINT
) AS $$
BEGIN
  RETURN QUERY
  WITH filtered AS (
    SELECT pf.*,
           COUNT(*) OVER() AS total_count
    FROM professors_full pf
    WHERE
      (p_university_slug IS NULL OR pf.university_slug = p_university_slug)
      AND (p_department IS NULL OR pf.department = p_department)
      AND (p_accepting_only = FALSE OR pf.accepting_students = TRUE)
      AND (
        p_field_slug IS NULL
        OR EXISTS (
          SELECT 1 FROM jsonb_array_elements(pf.research_fields::jsonb) f
          WHERE f->>'slug' = p_field_slug
        )
      )
      AND (
        p_query IS NULL OR p_query = ''
        OR pf.full_name ILIKE '%' || p_query || '%'
        OR pf.department ILIKE '%' || p_query || '%'
        OR EXISTS (
          SELECT 1 FROM jsonb_array_elements(pf.research_fields::jsonb) f
          WHERE f->>'name' ILIKE '%' || p_query || '%'
        )
        OR EXISTS (
          SELECT 1 FROM jsonb_array_elements_text(pf.research_interests::jsonb) i
          WHERE i ILIKE '%' || p_query || '%'
        )
      )
    ORDER BY pf.last_name ASC
    LIMIT p_limit OFFSET p_offset
  )
  SELECT
    f.id, f.university_id, f.university_slug, f.university_name,
    f.university_short, f.abbreviation, f.color_primary, f.color_secondary,
    f.color_text, f.first_name, f.last_name, f.full_name, f.initials,
    f.department, f.email, f.profile_url, f.bio, f.accepting_students,
    f.student_level, f.research_fields, f.research_interests, f.total_count
  FROM filtered f;
END;
$$ LANGUAGE plpgsql;
