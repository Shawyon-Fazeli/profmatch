import { Link } from 'react-router-dom'

export default function Footer({ university }) {
  return (
    <footer className="border-t border-slate-200 mt-16 py-8 px-6 text-center">
      <div className="max-w-5xl mx-auto">
        <div className="flex items-center justify-center gap-2 mb-3">
          <span className="w-1.5 h-1.5 rounded-full bg-blue-400" />
          <span className="font-serif font-bold text-slate-800">ProfMatch</span>
        </div>
        <p className="text-slate-400 text-xs leading-relaxed max-w-md mx-auto">
          Helping Ontario undergraduate and graduate students find research opportunities.{' '}
          {university
            ? `Browsing ${university.name}.`
            : 'Covering 11 Ontario universities.'}{' '}
          Not affiliated with any university.
        </p>
        <div className="flex items-center justify-center gap-4 mt-4 text-xs text-slate-400">
          <Link to="/" className="hover:text-slate-600 transition-colors">Home</Link>
          <span>·</span>
          <span>© {new Date().getFullYear()} ProfMatch</span>
          <span>·</span>
          <span>Ontario, Canada</span>
        </div>
      </div>
    </footer>
  )
}
