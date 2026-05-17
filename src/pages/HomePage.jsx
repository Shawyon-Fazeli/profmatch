import Navbar from '../components/Navbar.jsx'
import UniversityCard from '../components/UniversityCard.jsx'
import Footer from '../components/Footer.jsx'
import { UniversityCardSkeleton } from '../components/Skeletons.jsx'
import { useUniversities } from '../hooks/useData.js'

export default function HomePage() {
  const { universities, loading, error } = useUniversities()

  return (
    <div className="min-h-screen flex flex-col">
      <Navbar />

      {/* Hero */}
      <header className="bg-[#1a1a2e] px-6 py-16 sm:py-20 text-center">
        <h1 className="font-serif text-white text-4xl sm:text-5xl lg:text-6xl font-bold leading-tight mb-4">
          Find Your{' '}
          <span className="text-blue-400">Research Match</span>
        </h1>
        <p className="text-white/60 text-base sm:text-lg max-w-xl mx-auto leading-relaxed mb-10">
          Explore professors across Ontario's top universities. Search by field, discover
          research opportunities, and take the next step in your academic career.
        </p>

        {/* Stats */}
        <div className="flex items-center justify-center gap-8 sm:gap-12 flex-wrap">
          {[
            { num: '11', label: 'Universities' },
            { num: '1,000+', label: 'Professors' },
            { num: '40+', label: 'Research Fields' },
            { num: 'ON', label: 'Ontario, Canada' },
          ].map(s => (
            <div key={s.label} className="text-center">
              <div className="font-serif text-white text-2xl font-bold">{s.num}</div>
              <div className="text-white/45 text-xs mt-0.5">{s.label}</div>
            </div>
          ))}
        </div>
      </header>

      {/* Main content */}
      <main className="flex-1 max-w-6xl mx-auto w-full px-6 py-12">
        <div className="mb-8">
          <h2 className="font-serif text-2xl font-semibold text-slate-800 mb-1.5">
            Select a University
          </h2>
          <p className="text-slate-500 text-sm">
            Choose a university to explore its professors and research opportunities
          </p>
        </div>

        {/* Error state */}
        {error && (
          <div className="bg-red-50 border border-red-200 rounded-xl p-4 mb-6 text-red-700 text-sm">
            <strong>Connection error:</strong> {error}. Check your Supabase environment variables.
          </div>
        )}

        {/* University grid */}
        <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-4">
          {loading
            ? Array.from({ length: 11 }).map((_, i) => (
                <UniversityCardSkeleton key={i} />
              ))
            : universities.map((uni, i) => (
                <UniversityCard key={uni.id} university={uni} index={i} />
              ))}
        </div>

        {/* Feature callouts */}
        {!loading && (
          <div className="mt-16 grid grid-cols-1 sm:grid-cols-3 gap-6">
            {[
              {
                icon: '🔍',
                title: 'Smart Search',
                desc: 'Find professors by field, keyword, or name with live autocomplete suggestions.',
              },
              {
                icon: '🎓',
                title: 'Research-Ready',
                desc: 'Filter for professors actively accepting undergraduate or graduate students.',
              },
              {
                icon: '📧',
                title: 'One-Click Contact',
                desc: 'Copy professor emails instantly and link directly to faculty profile pages.',
              },
            ].map(f => (
              <div key={f.title} className="bg-white border border-slate-200 rounded-xl p-6">
                <div className="text-3xl mb-3">{f.icon}</div>
                <h3 className="font-semibold text-slate-800 mb-1.5">{f.title}</h3>
                <p className="text-slate-500 text-sm leading-relaxed">{f.desc}</p>
              </div>
            ))}
          </div>
        )}
      </main>

      <Footer />
    </div>
  )
}
