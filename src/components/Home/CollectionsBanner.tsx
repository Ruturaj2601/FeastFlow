import { TrendingUp, Award, Clock, Leaf } from 'lucide-react';

interface Collection {
  title: string;
  subtitle: string;
  icon: React.ReactNode;
  color: string;
  bgColor: string;
  places: number;
}

export function CollectionsBanner() {
  const collections: Collection[] = [
    {
      title: 'Trending',
      subtitle: 'Most popular right now',
      icon: <TrendingUp className="w-6 h-6" />,
      color: 'text-rose-600',
      bgColor: 'bg-rose-50',
      places: 8,
    },
    {
      title: 'Top Rated',
      subtitle: 'Highly rated by users',
      icon: <Award className="w-6 h-6" />,
      color: 'text-amber-600',
      bgColor: 'bg-amber-50',
      places: 6,
    },
    {
      title: 'Fast Delivery',
      subtitle: 'Under 30 minutes',
      icon: <Clock className="w-6 h-6" />,
      color: 'text-blue-600',
      bgColor: 'bg-blue-50',
      places: 5,
    },
    {
      title: 'Healthy Options',
      subtitle: 'Fresh and nutritious',
      icon: <Leaf className="w-6 h-6" />,
      color: 'text-green-600',
      bgColor: 'bg-green-50',
      places: 4,
    },
  ];

  return (
    <div className="py-12 bg-gray-50">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <h2 className="text-3xl font-bold text-gray-900 mb-8">Collections</h2>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
          {collections.map((collection) => (
            <button
              key={collection.title}
              className="bg-white rounded-2xl p-6 shadow-md hover:shadow-xl transition-all group text-left"
            >
              <div className={`${collection.bgColor} w-14 h-14 rounded-xl flex items-center justify-center mb-4 group-hover:scale-110 transition-transform`}>
                <div className={collection.color}>{collection.icon}</div>
              </div>
              <h3 className="text-xl font-bold text-gray-900 mb-1">{collection.title}</h3>
              <p className="text-sm text-gray-600 mb-3">{collection.subtitle}</p>
              <p className="text-xs text-gray-500">
                {collection.places} {collection.places === 1 ? 'place' : 'places'}
              </p>
            </button>
          ))}
        </div>
      </div>
    </div>
  );
}
