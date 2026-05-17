import { useState, useRef, useEffect } from 'react'
import { useAutocomplete } from '../hooks/useData.js'

export default function SearchBar({
  value,
  onChange,
  onSelectField,
  university,
  placeholder = 'Search by field, professor name, or keyword…',
}) {
  const [focused, setFocused] = useState(false)
  const [activeIndex, setActiveIndex] = useState(-1)
  const inputRef = useRef(null)
  const dropdownRef = useRef(null)
  const suggestions = useAutocomplete(value)

  const showDropdown = focused && value.length >= 2 && suggestions.length > 0

  // Close on outside click
  useEffect(() => {
    const handler = (e) => {
      if (
        inputRef.current && !inputRef.current.contains(e.target) &&
        dropdownRef.current && !dropdownRef.current.contains(e.target)
      ) {
        setFocused(false)
      }
    }
    document.addEventListener('mousedown', handler)
    return () => document.removeEventListener('mousedown', handler)
  }, [])

  const handleKeyDown = (e) => {
    if (!showDropdown) return
    if (e.key === 'ArrowDown') {
      e.preventDefault()
      setActiveIndex(i => Math.min(i + 1, suggestions.length - 1))
    } else if (e.key === 'ArrowUp') {
      e.preventDefault()
      setActiveIndex(i => Math.max(i - 1, -1))
    } else if (e.key === 'Enter' && activeIndex >= 0) {
      e.preventDefault()
      onSelectField(suggestions[activeIndex])
      setFocused(false)
    } else if (e.key === 'Escape') {
      setFocused(false)
    }
  }

  const handleSelect = (suggestion) => {
    onSelectField(suggestion)
    setFocused(false)
    setActiveIndex(-1)
  }

  const primaryColor = university?.color_primary || '#4f8ef7'

  return (
    <div className="relative flex-1" ref={inputRef}>
      {/* Input */}
      <div className="relative">
        <span className="absolute left-3.5 top-1/2 -translate-y-1/2 text-slate-400 text-base pointer-events-none">
          🔍
        </span>
        <input
          type="text"
          value={value}
          onChange={e => onChange(e.target.value)}
          onFocus={() => setFocused(true)}
          onKeyDown={handleKeyDown}
          placeholder={placeholder}
          autoComplete="off"
          className="w-full pl-10 pr-10 py-2.5 border-2 border-slate-200 rounded-xl text-sm text-slate-800 bg-slate-50 focus:bg-white focus:outline-none transition-colors placeholder:text-slate-400"
          style={{
            '--tw-ring-color': primaryColor,
          }}
          onFocusCapture={e => {
            e.target.style.borderColor = primaryColor
            e.target.style.background = '#fff'
          }}
          onBlurCapture={e => {
            e.target.style.borderColor = '#e2e8f0'
            e.target.style.background = ''
          }}
        />
        {value && (
          <button
            onClick={() => { onChange(''); onSelectField(null) }}
            className="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600 text-lg leading-none"
          >
            ×
          </button>
        )}
      </div>

      {/* Autocomplete dropdown */}
      {showDropdown && (
        <div
          ref={dropdownRef}
          className="absolute top-full left-0 right-0 mt-1 bg-white border border-slate-200 rounded-xl shadow-xl z-50 overflow-hidden animate-fade-up"
        >
          {suggestions.map((s, i) => (
            <button
              key={s.id}
              onMouseDown={() => handleSelect(s)}
              className={`
                w-full flex items-center gap-3 px-4 py-2.5 text-sm text-left transition-colors
                ${i === activeIndex ? 'bg-slate-100' : 'hover:bg-slate-50'}
              `}
            >
              <span className="text-base">{s.emoji}</span>
              <span className="flex-1 font-medium text-slate-800">{s.name}</span>
              <span
                className="text-[11px] px-2 py-0.5 rounded-full font-medium shrink-0"
                style={{
                  background: university?.color_secondary || '#e8f0fe',
                  color: primaryColor,
                }}
              >
                {s.category}
              </span>
            </button>
          ))}
        </div>
      )}
    </div>
  )
}
