import { Routes, Route } from 'react-router-dom'
import HomePage from './pages/HomePage.jsx'
import UniversityPage from './pages/UniversityPage.jsx'
import NotFoundPage from './pages/NotFoundPage.jsx'

export default function App() {
  return (
    <Routes>
      <Route path="/" element={<HomePage />} />
      <Route path="/university/:slug" element={<UniversityPage />} />
      <Route path="*" element={<NotFoundPage />} />
    </Routes>
  )
}
