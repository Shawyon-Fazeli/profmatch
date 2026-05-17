import { Link, useNavigate } from 'react-router-dom'

export default function Navbar({ university = null, showBack = false }) {
  const navigate = useNavigate()
  const primaryColor = university?.color_primary || '#1a1a2e'

  return (
    <nav
      className="sticky top-0 z-50 flex items-center justify-between px-6 h-[60px] shadow-sm"
      style={{ background: primaryColor }}
    >
      {/* Logo */}
      <Link to="/" className="flex items-center gap-2 no-underline">
        <span className="w-2 h-2 rounded-full bg-blue-400 inline-block" />
        <span
          className="font-serif font-bold text-xl tracking-tight text-white"
          style={{ letterSpacing: '-0.3px' }}
        >
          ProfMatch
        </span>
      </Link>

      {/* Centre: university name if on university page */}
      {university && (
        <span className="hidden sm:block text-white/70 text-sm font-medium truncate max-w-xs">
          {university.short_name}
        </span>
      )}

      {/* Right */}
      <div className="flex items-center gap-3">
        {showBack && (
          <button
            onClick={() => navigate('/')}
            className="text-white/90 hover:text-white bg-white/10 hover:bg-white/20 transition-colors px-3 py-1.5 rounded-lg text-sm font-medium"
          >
            ← All Universities
          </button>
        )}
        <span className="hidden sm:inline-flex items-center bg-white/10 text-white/80 text-xs font-medium px-3 py-1 rounded-full">
          Ontario, Canada
        </span>
      </div>
    </nav>
  )
}
