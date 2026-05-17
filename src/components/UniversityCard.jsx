import { useNavigate } from 'react-router-dom'

export default function UniversityCard({ university, index = 0 }) {
  const navigate = useNavigate()
  const staggerClass = `stagger-${Math.min(index + 1, 12)}`

  const handleClick = () => {
    navigate(`/university/${university.slug}`)
  }

  const logoTextColor = university.color_text === '#000000' ? '#000' : '#fff'

  return (
    <button
      onClick={handleClick}
      className={`
        group relative bg-white border-2 border-slate-200 rounded-xl p-6 text-center
        cursor-pointer transition-all duration-250 hover:-translate-y-1 text-left w-full
        hover:shadow-lg animate-fade-up ${staggerClass}
      `}
      style={{
        '--hover-border': university.color_primary,
      }}
      onMouseEnter={e => {
        e.currentTarget.style.borderColor = university.color_primary
      }}
      onMouseLeave={e => {
        e.currentTarget.style.borderColor = '#e2e8f0'
      }}
    >
      {/* Top colour bar */}
      <div
        className="absolute top-0 left-0 right-0 h-1 rounded-t-xl"
        style={{ background: university.color_primary }}
      />

      {/* Logo circle */}
      <div
        className="w-14 h-14 rounded-full flex items-center justify-center mx-auto mb-3 font-serif font-bold text-lg shadow-sm"
        style={{
          background: university.color_primary,
          color: logoTextColor,
        }}
      >
        {university.abbreviation}
      </div>

      {/* Name */}
      <div className="font-semibold text-slate-800 text-sm leading-tight mb-1">
        {university.short_name}
      </div>

      {/* City */}
      <div className="text-xs text-slate-400 mb-2">{university.city}</div>

      {/* Prof count */}
      <div
        className="text-xs font-medium px-2 py-0.5 rounded-full inline-block"
        style={{
          background: university.color_secondary,
          color: university.color_primary,
        }}
      >
        {university.professor_count}+ researchers
      </div>

      {/* Arrow */}
      <div
        className="absolute bottom-3 right-3 text-base opacity-0 group-hover:opacity-100 transition-opacity"
        style={{ color: university.color_primary }}
      >
        →
      </div>
    </button>
  )
}
