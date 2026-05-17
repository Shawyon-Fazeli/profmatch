import { useState } from 'react'

export default function ProfessorCard({ professor, index = 0 }) {
  const [copied, setCopied] = useState(false)

  const staggerClass = `stagger-${Math.min((index % 9) + 1, 12)}`

  const logoTextColor = professor.color_text === '#000000' ? '#000' : '#fff'

  const fields = Array.isArray(professor.research_fields)
    ? professor.research_fields
    : []

  const interests = Array.isArray(professor.research_interests)
    ? professor.research_interests
    : []

  const primaryField = fields.find(f => f.is_primary) || fields[0]

  const handleCopyEmail = async () => {
    if (!professor.email) return
    try {
      await navigator.clipboard.writeText(professor.email)
      setCopied(true)
      setTimeout(() => setCopied(false), 2000)
    } catch {
      // fallback: do nothing
    }
  }

  return (
    <article
      className={`
        group bg-white border-2 border-slate-200 rounded-xl overflow-hidden
        transition-all duration-250 hover:-translate-y-0.5
        animate-fade-up ${staggerClass}
        flex flex-col
      `}
      style={{ '--uni-primary': professor.color_primary }}
      onMouseEnter={e => {
        e.currentTarget.style.borderColor = professor.color_primary
        e.currentTarget.style.boxShadow = `0 8px 30px ${professor.color_primary}22`
      }}
      onMouseLeave={e => {
        e.currentTarget.style.borderColor = '#e2e8f0'
        e.currentTarget.style.boxShadow = 'none'
      }}
    >
      {/* Card header */}
      <div className="p-5 border-b border-slate-100 flex items-start gap-4">
        {/* Avatar */}
        <div
          className="w-12 h-12 rounded-full flex items-center justify-center font-serif font-bold text-base shrink-0 shadow-sm"
          style={{
            background: professor.color_primary,
            color: logoTextColor,
          }}
        >
          {professor.initials}
        </div>

        {/* Info */}
        <div className="flex-1 min-w-0">
          <h3 className="font-semibold text-slate-900 text-[15px] leading-snug mb-0.5">
            {professor.full_name}
          </h3>
          <p className="text-xs text-slate-500 leading-snug mb-2 line-clamp-2">
            {professor.department}
          </p>

          <div className="flex flex-wrap gap-1.5">
            {/* Primary field badge */}
            {primaryField && (
              <span
                className="text-[11px] font-medium px-2 py-0.5 rounded-full"
                style={{
                  background: professor.color_secondary,
                  color: professor.color_primary,
                }}
              >
                {primaryField.emoji} {primaryField.name}
              </span>
            )}
            {/* Accepting students badge */}
            {professor.accepting_students && (
              <span className="text-[11px] font-medium px-2 py-0.5 rounded-full bg-green-50 text-green-700 border border-green-100">
                ✓ Accepting students
              </span>
            )}
          </div>
        </div>
      </div>

      {/* Research interests */}
      <div className="px-5 pt-4 pb-3 flex-1">
        <p className="text-[10px] uppercase tracking-widest text-slate-400 font-semibold mb-2">
          Research Interests
        </p>
        <div className="flex flex-wrap gap-1.5">
          {interests.slice(0, 4).map((interest, i) => (
            <span
              key={i}
              className="text-xs px-2.5 py-1 rounded-md bg-slate-50 text-slate-600 border border-slate-100"
            >
              {interest}
            </span>
          ))}
          {interests.length > 4 && (
            <span className="text-xs px-2.5 py-1 rounded-md bg-slate-50 text-slate-400 border border-slate-100">
              +{interests.length - 4} more
            </span>
          )}
          {interests.length === 0 && (
            <span className="text-xs text-slate-400 italic">No interests listed</span>
          )}
        </div>
      </div>

      {/* Footer */}
      <div className="px-5 py-3 bg-slate-50 border-t border-slate-100 flex items-center justify-between gap-2">
        {/* Email */}
        <div className="flex items-center gap-1.5 min-w-0">
          <span className="text-slate-400 text-xs shrink-0">✉</span>
          <span className="text-xs text-slate-500 truncate">
            {professor.email || 'Email not listed'}
          </span>
        </div>

        {/* Action buttons */}
        <div className="flex gap-1.5 shrink-0">
          {professor.email && (
            <button
              onClick={handleCopyEmail}
              className="text-xs px-3 py-1.5 rounded-lg border border-slate-200 bg-white text-slate-600 hover:border-slate-300 hover:text-slate-800 transition-colors font-medium"
            >
              {copied ? '✓ Copied' : 'Copy email'}
            </button>
          )}
          {professor.profile_url && (
            <a
              href={professor.profile_url}
              target="_blank"
              rel="noopener noreferrer"
              className="text-xs px-3 py-1.5 rounded-lg font-medium text-white transition-opacity hover:opacity-90 no-underline"
              style={{ background: professor.color_primary }}
            >
              Profile →
            </a>
          )}
        </div>
      </div>
    </article>
  )
}
