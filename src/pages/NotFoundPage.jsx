import { Link } from 'react-router-dom'
import Navbar from '../components/Navbar.jsx'

export default function NotFoundPage() {
  return (
    <div className="min-h-screen flex flex-col">
      <Navbar />
      <div className="flex-1 flex items-center justify-center px-6">
        <div className="text-center animate-fade-up">
          <div className="text-6xl mb-4">🎓</div>
          <h1 className="font-serif text-3xl font-bold text-slate-800 mb-3">Page not found</h1>
          <p className="text-slate-500 text-base max-w-sm mx-auto mb-8 leading-relaxed">
            The page you're looking for doesn't exist. Head back home to explore universities and research opportunities.
          </p>
          <Link
            to="/"
            className="inline-block px-6 py-3 bg-[#1a1a2e] text-white rounded-xl font-semibold text-sm hover:bg-[#16213e] transition-colors no-underline"
          >
            Back to ProfMatch
          </Link>
        </div>
      </div>
    </div>
  )
}
