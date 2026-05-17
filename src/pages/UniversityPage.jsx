import { useState, useCallback } from 'react'
import { useParams, useNavigate } from 'react-router-dom'
import Navbar from '../components/Navbar.jsx'
import SearchBar from '../components/SearchBar.jsx'
import FieldGrid from '../components/FieldGrid.jsx'
import ProfessorCard from '../components/ProfessorCard.jsx'
import Pagination from '../components/Pagination.jsx'
import EmptyState from '../components/EmptyState.jsx'
import Footer from '../components/Footer.jsx'
import { ProfessorCardSkeleton, FieldGridSkeleton } from '../components/Skeletons.jsx'
import {
  useUniversity,
  useResearchFields,
  useDepartments,
  useProfessorSearch,
  useDebounce,
} from '../hooks/useData.js'
import { DEFAULT_PER_PAGE } from '../lib/constants.js'

export default function UniversityPage() {
  const { slug } = useParams()
  const navigate = useNavigate()

  const { university, loading: uniLoading, error: uniError } = useUniversity(slug)
  const { fields, loading: fieldsLoading } = useResearchFields()
  const departments = useDepartments(university?.id)

  // Search state
  const [searchInput, setSearchInput] = useState('')
  const [selectedField, setSelectedField] = useState(null)
  const [selectedDept, setSelectedDept] = useState('')
  const [acceptingOnly, setAcceptingOnly] = useState(false)
  const [page, setPage] = useState(1)
  const [viewMode, setViewMode] = useState('grid') // 'grid' | 'list'

  const debouncedQuery = useDebounce(searchInput, 350)

  // Only search when a field is selected OR a search query is entered
  const hasSearch = !!selectedField || debouncedQuery.length >= 2

  const { professors, totalCount, totalPages, loading: searchLoading } = useProfessorSearch({
    universitySlug: hasSearch ? slug : null,
    fieldSlug:      selectedField?.slug || null,
    query:          debouncedQuery || null,
    department:     selectedDept || null,
    acceptingOnly,
    page,
    perPage:        DEFAULT_PER_PAGE,
  })

  const handleFieldSelect = useCallback((field) => {
    setSelectedField(field)
    if (field) setSearchInput(field.name)
    setPage(1)
    setSelectedDept('')
  }, [])

  const handleSearchChange = useCallback((val) => {
    setSearchInput(val)
    if (!val) setSelectedField(null)
    setPage(1)
  }, [])

  const handleClearAll = () => {
    setSearchInput('')
    setSelectedField(null)
    setSelectedDept('')
    setAcceptingOnly(false)
    setPage(1)
  }

  const handlePageChange = (p) => {
    setPage(p)
    window.scrollTo({ top: 200, behavior: 'smooth' })
  }

  if (uniError) {
    return (
      <div className="min-h-screen flex flex-col">
        <Navbar showBack />
        <div className="flex-1 flex items-center justify-center p-8">
          <div className="text-center">
            <div className="text-5xl mb-4">⚠️</div>
            <h2 className="font-serif text-xl font-semibold text-slate-800 mb-2">University not found</h2>
            <p className="text-slate-500 text-sm mb-6">{uniError}</p>
            <button
              onClick={() => navigate('/')}
              className="px-5 py-2.5 bg-slate-800 text-white rounded-xl text-sm font-semibold"
            >
              Back to home
            </button>
          </div>
        </div>
      </div>
    )
  }

  const primaryColor = university?.color_primary || '#1a1a2e'
  const secondaryColor = university?.color_secondary || '#e8f0fe'
  const logoTextColor = university?.color_text === '#000000' ? '#000' : '#fff'

  return (
    <div className="min-h-screen flex flex-col bg-slate-50">
      <Navbar university={university} showBack />

      {/* University header */}
      <header className="bg-white border-b border-slate-200 px-6 py-5">
        <div className="max-w-6xl mx-auto flex items-center gap-4">
          {uniLoading ? (
            <div className="w-16 h-16 rounded-full bg-slate-200 animate-pulse shrink-0" />
          ) : (
            <div
              className="w-16 h-16 rounded-full flex items-center justify-center font-serif font-bold text-xl shrink-0 shadow-sm"
              style={{ background: primaryColor, color: logoTextColor }}
            >
              {university?.abbreviation}
            </div>
          )}
          <div>
            {uniLoading ? (
              <div className="space-y-2">
                <div className="h-6 w-64 bg-slate-200 rounded animate-pulse" />
                <div className="h-4 w-40 bg-slate-200 rounded animate-pulse" />
              </div>
            ) : (
              <>
                <h1 className="font-serif text-xl sm:text-2xl font-bold text-slate-900 leading-tight">
                  {university?.name}
                </h1>
                <p className="text-slate-500 text-sm mt-0.5">
                  {university?.city}, Ontario · Research Opportunity Explorer
                </p>
                {selectedField && (
                  <div className="mt-2 flex items-center gap-2">
                    <span
                      className="text-xs font-semibold px-2.5 py-1 rounded-full inline-flex items-center gap-1"
                      style={{ background: secondaryColor, color: primaryColor }}
                    >
                      {selectedField.emoji} {selectedField.name}
                    </span>
                    <button
                      onClick={handleClearAll}
                      className="text-xs text-slate-400 hover:text-slate-600 underline"
                    >
                      Clear
                    </button>
                  </div>
                )}
              </>
            )}
          </div>
        </div>
      </header>

      {/* Sticky search bar */}
      <div className="sticky top-[60px] z-40 bg-white/95 backdrop-blur-sm border-b border-slate-200 px-6 py-3">
        <div className="max-w-6xl mx-auto flex flex-wrap items-center gap-3">
          {/* Search input */}
          <SearchBar
            value={searchInput}
            onChange={handleSearchChange}
            onSelectField={handleFieldSelect}
            university={university}
            placeholder="Search field, professor name, or keyword…"
          />

          {/* Department filter */}
          {departments.length > 0 && (
            <select
              value={selectedDept}
              onChange={e => { setSelectedDept(e.target.value); setPage(1) }}
              className="px-3 py-2.5 border-2 border-slate-200 rounded-xl text-sm text-slate-700 bg-slate-50 focus:outline-none min-w-[160px] max-w-[220px]"
              style={{ focusBorderColor: primaryColor }}
            >
              <option value="">All Departments</option>
              {departments.map(d => (
                <option key={d} value={d}>
                  {d.replace('Department of ', '').replace('School of ', '')}
                </option>
              ))}
            </select>
          )}

          {/* Accepting only toggle */}
          <label className="flex items-center gap-2 cursor-pointer shrink-0">
            <div
              onClick={() => { setAcceptingOnly(v => !v); setPage(1) }}
              className={`w-9 h-5 rounded-full transition-colors cursor-pointer relative ${
                acceptingOnly ? 'bg-green-500' : 'bg-slate-200'
              }`}
            >
              <div
                className={`absolute top-0.5 w-4 h-4 rounded-full bg-white shadow transition-transform ${
                  acceptingOnly ? 'translate-x-4' : 'translate-x-0.5'
                }`}
              />
            </div>
            <span className="text-xs text-slate-600 font-medium whitespace-nowrap">
              Accepting students
            </span>
          </label>

          {/* View toggle */}
          <div className="flex gap-1 ml-auto">
            {['grid', 'list'].map(mode => (
              <button
                key={mode}
                onClick={() => setViewMode(mode)}
                className={`px-2.5 py-1.5 rounded-lg border text-xs font-medium transition-all ${
                  viewMode === mode
                    ? 'text-white border-transparent'
                    : 'border-slate-200 bg-white text-slate-500 hover:border-slate-300'
                }`}
                style={viewMode === mode ? { background: primaryColor, borderColor: primaryColor } : {}}
                title={`${mode === 'grid' ? 'Grid' : 'List'} view`}
              >
                {mode === 'grid' ? '⊞' : '☰'}
              </button>
            ))}
          </div>
        </div>
      </div>

      {/* Main content */}
      <main className="flex-1 max-w-6xl mx-auto w-full px-6 py-8">

        {/* Results bar */}
        {hasSearch && (
          <div className="flex items-center justify-between mb-5 flex-wrap gap-2">
            <div className="text-sm text-slate-500">
              {searchLoading ? (
                <span>Searching…</span>
              ) : (
                <>
                  <strong className="text-slate-800">{totalCount}</strong>{' '}
                  professor{totalCount !== 1 ? 's' : ''} found
                  {selectedField && (
                    <span className="text-slate-400"> in {selectedField.name}</span>
                  )}
                  {selectedDept && (
                    <span className="text-slate-400"> · {selectedDept.replace('Department of ', '')}</span>
                  )}
                  {acceptingOnly && (
                    <span className="text-green-600"> · accepting students</span>
                  )}
                </>
              )}
            </div>
            {(selectedField || searchInput || selectedDept || acceptingOnly) && (
              <button
                onClick={handleClearAll}
                className="text-xs text-slate-400 hover:text-slate-700 border border-slate-200 px-3 py-1.5 rounded-lg hover:border-slate-300 transition-colors"
              >
                Clear all filters ×
              </button>
            )}
          </div>
        )}

        {/* Content area */}
        {!hasSearch ? (
          // Show field browser
          fieldsLoading ? <FieldGridSkeleton /> : (
            <FieldGrid fields={fields} onSelect={handleFieldSelect} university={university} />
          )
        ) : searchLoading ? (
          // Show skeletons
          <div className={viewMode === 'list'
            ? 'space-y-4'
            : 'grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5'
          }>
            {Array.from({ length: DEFAULT_PER_PAGE }).map((_, i) => (
              <ProfessorCardSkeleton key={i} />
            ))}
          </div>
        ) : professors.length === 0 ? (
          // Empty state
          <EmptyState
            title="No professors found"
            message={`Try a different search term, remove filters, or browse all fields.`}
            action={{ label: 'Clear filters', onClick: handleClearAll, color: primaryColor }}
          />
        ) : (
          // Results
          <>
            <div
              className={
                viewMode === 'list'
                  ? 'space-y-4'
                  : 'grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5'
              }
            >
              {professors.map((prof, i) => (
                <ProfessorCard key={prof.id} professor={prof} index={i} />
              ))}
            </div>

            <Pagination
              currentPage={page}
              totalPages={totalPages}
              onPageChange={handlePageChange}
              university={university}
            />

            {/* Page info */}
            {totalPages > 1 && (
              <p className="text-center text-xs text-slate-400 -mt-4">
                Page {page} of {totalPages} · {totalCount} total results
              </p>
            )}
          </>
        )}
      </main>

      <Footer university={university} />
    </div>
  )
}
