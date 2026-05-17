export default function EmptyState({ title, message, action }) {
  return (
    <div className="flex flex-col items-center justify-center py-20 px-6 text-center animate-fade-up">
      <div className="text-5xl mb-4">🔍</div>
      <h3 className="font-serif text-lg font-semibold text-slate-800 mb-2">{title}</h3>
      <p className="text-slate-500 text-sm max-w-sm leading-relaxed mb-6">{message}</p>
      {action && (
        <button
          onClick={action.onClick}
          className="px-5 py-2.5 rounded-xl text-sm font-semibold text-white transition-opacity hover:opacity-90"
          style={{ background: action.color || '#4f8ef7' }}
        >
          {action.label}
        </button>
      )}
    </div>
  )
}
