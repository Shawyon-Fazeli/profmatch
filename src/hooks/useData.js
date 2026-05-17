import { useState, useEffect, useCallback, useRef } from 'react'
import {
  fetchUniversities,
  fetchUniversity,
  fetchResearchFields,
  fetchDepartments,
  searchProfessors,
  fetchAutocompleteSuggestions,
} from '../lib/supabase.js'
import { DEFAULT_PER_PAGE } from '../lib/constants.js'

// ── useUniversities ────────────────────────────────────────────────────────────
export function useUniversities() {
  const [universities, setUniversities] = useState([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState(null)

  useEffect(() => {
    let cancelled = false
    setLoading(true)
    fetchUniversities()
      .then(data => { if (!cancelled) setUniversities(data) })
      .catch(err => { if (!cancelled) setError(err.message) })
      .finally(() => { if (!cancelled) setLoading(false) })
    return () => { cancelled = true }
  }, [])

  return { universities, loading, error }
}

// ── useUniversity ──────────────────────────────────────────────────────────────
export function useUniversity(slug) {
  const [university, setUniversity] = useState(null)
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState(null)

  useEffect(() => {
    if (!slug) return
    let cancelled = false
    setLoading(true)
    fetchUniversity(slug)
      .then(data => { if (!cancelled) setUniversity(data) })
      .catch(err => { if (!cancelled) setError(err.message) })
      .finally(() => { if (!cancelled) setLoading(false) })
    return () => { cancelled = true }
  }, [slug])

  return { university, loading, error }
}

// ── useResearchFields ──────────────────────────────────────────────────────────
export function useResearchFields() {
  const [fields, setFields] = useState([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState(null)

  useEffect(() => {
    let cancelled = false
    fetchResearchFields()
      .then(data => { if (!cancelled) setFields(data) })
      .catch(err => { if (!cancelled) setError(err.message) })
      .finally(() => { if (!cancelled) setLoading(false) })
    return () => { cancelled = true }
  }, [])

  return { fields, loading, error }
}

// ── useDepartments ─────────────────────────────────────────────────────────────
export function useDepartments(universityId) {
  const [departments, setDepartments] = useState([])

  useEffect(() => {
    if (!universityId) return
    fetchDepartments(universityId)
      .then(setDepartments)
      .catch(() => setDepartments([]))
  }, [universityId])

  return departments
}

// ── useProfessorSearch ─────────────────────────────────────────────────────────
export function useProfessorSearch(params) {
  const [result, setResult] = useState({ professors: [], totalCount: 0, totalPages: 0 })
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState(null)
  const paramsRef = useRef(params)

  const run = useCallback(async (searchParams) => {
    setLoading(true)
    setError(null)
    try {
      const data = await searchProfessors(searchParams)
      setResult(data)
    } catch (err) {
      setError(err.message)
    } finally {
      setLoading(false)
    }
  }, [])

  useEffect(() => {
    // Only search if we have a university selected
    if (!params.universitySlug) return
    run(params)
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [
    params.universitySlug,
    params.fieldSlug,
    params.query,
    params.department,
    params.acceptingOnly,
    params.page,
    params.perPage,
  ])

  return { ...result, loading, error, refetch: run }
}

// ── useAutocomplete ────────────────────────────────────────────────────────────
export function useAutocomplete(query) {
  const [suggestions, setSuggestions] = useState([])
  const timerRef = useRef(null)

  useEffect(() => {
    if (!query || query.length < 2) {
      setSuggestions([])
      return
    }
    clearTimeout(timerRef.current)
    timerRef.current = setTimeout(() => {
      fetchAutocompleteSuggestions(query)
        .then(setSuggestions)
        .catch(() => setSuggestions([]))
    }, 200)
    return () => clearTimeout(timerRef.current)
  }, [query])

  return suggestions
}

// ── useDebounce ────────────────────────────────────────────────────────────────
export function useDebounce(value, delay = 300) {
  const [debounced, setDebounced] = useState(value)
  useEffect(() => {
    const t = setTimeout(() => setDebounced(value), delay)
    return () => clearTimeout(t)
  }, [value, delay])
  return debounced
}
