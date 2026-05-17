const FIELD_EMOJIS = {
  Neuroscience: '🧠', Bacteriophages: '🦠', 'Molecular Biology': '🧬',
  'Cancer Research': '🎗️', Psychology: '🧠', Mathematics: '📐',
  Immunology: '🛡️', Genetics: '🧬', Biochemistry: '⚗️',
  'Artificial Intelligence': '🤖', 'Machine Learning': '💻',
  Bioinformatics: '💻', Pharmacology: '💊', Epidemiology: '📈',
  Cardiology: '❤️', Oncology: '🎗️', 'Stem Cell Biology': '🔬',
  'Computational Biology': '💻', 'Environmental Science': '🌿',
  Microbiology: '🦠', Virology: '🦠', 'Structural Biology': '🔬',
  'Cell Biology': '🔬', 'Systems Biology': '🔬', 'Biomedical Engineering': '⚙️',
  'Public Health': '🏥', 'Cognitive Science': '🧠', Statistics: '📊',
  'Organic Chemistry': '⚗️', 'Evolutionary Biology': '🦎', Ecology: '🌿',
  Genomics: '🧬', Proteomics: '🧬', 'Drug Discovery': '💊',
  Bioethics: '⚖️', 'Developmental Biology': '🌱', Physiology: '🫀',
  Pathology: '🔬', Endocrinology: '🔬', Neurology: '🧠',
}

export default function FieldGrid({ fields, onSelect, university }) {
  const grouped = fields.reduce((acc, f) => {
    const cat = f.category || 'Other'
    if (!acc[cat]) acc[cat] = []
    acc[cat].push(f)
    return acc
  }, {})

  const primaryColor = university?.color_primary || '#4f8ef7'
  const secondaryColor = university?.color_secondary || '#e8f0fe'

  return (
    <div className="space-y-8 animate-fade-up">
      <div>
        <h2 className="font-serif text-xl font-semibold text-slate-800 mb-1">
          Browse Research Fields
        </h2>
        <p className="text-slate-500 text-sm">
          Select a field to see professors at {university?.short_name || 'this university'}
        </p>
      </div>

      {Object.entries(grouped).map(([category, categoryFields]) => (
        <div key={category}>
          <h3 className="text-xs font-semibold uppercase tracking-widest text-slate-400 mb-3">
            {category}
          </h3>
          <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-2">
            {categoryFields.map(field => (
              <button
                key={field.id}
                onClick={() => onSelect(field)}
                className="group flex items-center gap-2.5 bg-white border border-slate-200 rounded-xl px-4 py-3 text-left transition-all duration-200 hover:-translate-y-0.5 hover:shadow-md"
                onMouseEnter={e => {
                  e.currentTarget.style.borderColor = primaryColor
                  e.currentTarget.style.background = secondaryColor
                }}
                onMouseLeave={e => {
                  e.currentTarget.style.borderColor = '#e2e8f0'
                  e.currentTarget.style.background = '#fff'
                }}
              >
                <span className="text-lg shrink-0">{field.emoji || FIELD_EMOJIS[field.name] || '🔬'}</span>
                <span
                  className="text-sm font-medium text-slate-700 leading-tight group-hover:text-slate-900"
                  style={{ '--hover-color': primaryColor }}
                >
                  {field.name}
                </span>
              </button>
            ))}
          </div>
        </div>
      ))}
    </div>
  )
}
