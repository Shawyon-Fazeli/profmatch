import { createClient } from '@supabase/supabase-js'

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY

if (!supabaseUrl || !supabaseAnonKey) {
  throw new Error(
    'Missing Supabase environment variables.\n' +
    'Copy .env.example to .env.local and fill in your Supabase project URL and anon key.'
  )
}

export const supabase = createClient(supabaseUrl, supabaseAnonKey, {
  auth: {
    persistSession: false,
  },
})

// ── Database helpers ───────────────────────────────────────────────────────────

/**
 * Fetch all universities with their professor counts.
 */
export async function fetchUniversities() {
  const { data, error } = await supabase
    .from('universities')
    .select('*')
    .order('name')

  if (error) throw error
  return data
}

/**
 * Fetch a single university by slug.
 */
export async function fetchUniversity(slug) {
  const { data, error } = await supabase
    .from('universities')
    .select('*')
    .eq('slug', slug)
    .single()

  if (error) throw error
  return data
}

/**
 * Fetch all research fields, ordered by category then name.
 */
export async function fetchResearchFields() {
  const { data, error } = await supabase
    .from('research_fields')
    .select('*')
    .order('category')
    .order('name')

  if (error) throw error
  return data
}

/**
 * Fetch distinct departments for a given university (for filter dropdown).
 */
export async function fetchDepartments(universityId) {
  const { data, error } = await supabase
    .from('professors')
    .select('department')
    .eq('university_id', universityId)
    .order('department')

  if (error) throw error
  // Deduplicate
  return [...new Set(data.map(d => d.department))]
}

/**
 * Search professors using the server-side function.
 *
 * @param {Object} params
 * @param {string|null} params.universitySlug
 * @param {string|null} params.fieldSlug
 * @param {string|null} params.query
 * @param {string|null} params.department
 * @param {boolean}     params.acceptingOnly
 * @param {number}      params.page          - 1-indexed
 * @param {number}      params.perPage
 */
export async function searchProfessors({
  universitySlug = null,
  fieldSlug = null,
  query = null,
  department = null,
  acceptingOnly = false,
  page = 1,
  perPage = 9,
} = {}) {
  const offset = (page - 1) * perPage

  const { data, error } = await supabase.rpc('search_professors', {
    p_university_slug: universitySlug || null,
    p_field_slug:      fieldSlug      || null,
    p_query:           query && query.trim() ? query.trim() : null,
    p_department:      department     || null,
    p_accepting_only:  acceptingOnly,
    p_limit:           perPage,
    p_offset:          offset,
  })

  if (error) throw error

  const totalCount = data?.[0]?.total_count ?? 0

  return {
    professors: data ?? [],
    totalCount: Number(totalCount),
    totalPages: Math.ceil(Number(totalCount) / perPage),
    page,
    perPage,
  }
}

/**
 * Fetch autocomplete suggestions for the search bar.
 * Returns matching field names.
 */
export async function fetchAutocompleteSuggestions(query) {
  if (!query || query.length < 2) return []

  const { data, error } = await supabase
    .from('research_fields')
    .select('id, name, slug, emoji, category')
    .ilike('name', `%${query}%`)
    .order('name')
    .limit(8)

  if (error) throw error
  return data ?? []
}
