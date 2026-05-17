function Skeleton({ className = '' }) {
  return (
    <div className={`animate-pulse bg-slate-200 rounded-lg ${className}`} />
  )
}

export function UniversityCardSkeleton() {
  return (
    <div className="bg-white border-2 border-slate-200 rounded-xl p-6 text-center">
      <Skeleton className="w-14 h-14 rounded-full mx-auto mb-3" />
      <Skeleton className="h-4 w-24 mx-auto mb-2" />
      <Skeleton className="h-3 w-16 mx-auto mb-2" />
      <Skeleton className="h-5 w-20 mx-auto rounded-full" />
    </div>
  )
}

export function ProfessorCardSkeleton() {
  return (
    <div className="bg-white border-2 border-slate-200 rounded-xl overflow-hidden">
      <div className="p-5 border-b border-slate-100 flex items-start gap-4">
        <Skeleton className="w-12 h-12 rounded-full shrink-0" />
        <div className="flex-1 space-y-2">
          <Skeleton className="h-4 w-40" />
          <Skeleton className="h-3 w-56" />
          <Skeleton className="h-5 w-28 rounded-full" />
        </div>
      </div>
      <div className="px-5 pt-4 pb-3">
        <Skeleton className="h-3 w-28 mb-3" />
        <div className="flex flex-wrap gap-1.5">
          <Skeleton className="h-7 w-24 rounded-md" />
          <Skeleton className="h-7 w-32 rounded-md" />
          <Skeleton className="h-7 w-20 rounded-md" />
        </div>
      </div>
      <div className="px-5 py-3 bg-slate-50 border-t border-slate-100 flex items-center justify-between">
        <Skeleton className="h-3 w-36" />
        <div className="flex gap-1.5">
          <Skeleton className="h-7 w-20 rounded-lg" />
          <Skeleton className="h-7 w-16 rounded-lg" />
        </div>
      </div>
    </div>
  )
}

export function FieldGridSkeleton() {
  return (
    <div className="space-y-8 animate-pulse">
      <div>
        <Skeleton className="h-6 w-48 mb-2" />
        <Skeleton className="h-4 w-72" />
      </div>
      {[0, 1].map(g => (
        <div key={g}>
          <Skeleton className="h-3 w-24 mb-3" />
          <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-2">
            {Array.from({ length: 8 }).map((_, i) => (
              <Skeleton key={i} className="h-12 rounded-xl" />
            ))}
          </div>
        </div>
      ))}
    </div>
  )
}
