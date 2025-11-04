import { ChevronRight } from 'lucide-react';

interface Cuisine {
  name: string;
  image: string;
  count: number;
}

interface CuisineCategoriesProps {
  onSelectCuisine: (cuisine: string) => void;
}

export function CuisineCategories({ onSelectCuisine }: CuisineCategoriesProps) {
  const cuisines: Cuisine[] = [
    {
      name: 'Maharashtrian',
      image: 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg?w=400',
      count: 3,
    },
    {
      name: 'Seafood',
      image: 'https://images.pexels.com/photos/1343504/pexels-photo-1343504.jpeg?w=400',
      count: 3,
    },
    {
      name: 'Parsi',
      image: 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg?w=400',
      count: 3,
    },
    {
      name: 'Street Food',
      image: 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg?w=400',
      count: 2,
    },
    {
      name: 'South Indian',
      image: 'https://images.pexels.com/photos/5560763/pexels-photo-5560763.jpeg?w=400',
      count: 3,
    },
    {
      name: 'Gujarati',
      image: 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg?w=400',
      count: 4,
    },
    {
      name: 'North Indian',
      image: 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg?w=400',
      count: 4,
    },
    {
      name: 'Bakery',
      image: 'https://images.pexels.com/photos/1721932/pexels-photo-1721932.jpeg?w=400',
      count: 3,
    },
  ];

  return (
    <div className="py-12 bg-white">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex items-center justify-between mb-8">
          <h2 className="text-3xl font-bold text-gray-900">Explore cuisines</h2>
          <button className="flex items-center gap-2 text-rose-500 font-semibold hover:text-rose-600 transition-colors">
            See all
            <ChevronRight className="w-5 h-5" />
          </button>
        </div>

        <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-8 gap-4">
          {cuisines.map((cuisine) => (
            <button
              key={cuisine.name}
              onClick={() => onSelectCuisine(cuisine.name)}
              className="group"
            >
              <div className="relative aspect-square rounded-2xl overflow-hidden mb-3 shadow-md group-hover:shadow-xl transition-all">
                <img
                  src={cuisine.image}
                  alt={cuisine.name}
                  className="w-full h-full object-cover group-hover:scale-110 transition-transform duration-300"
                />
                <div className="absolute inset-0 bg-gradient-to-t from-black/60 to-transparent"></div>
                <div className="absolute bottom-3 left-3 right-3">
                  <h3 className="text-white font-bold text-lg">{cuisine.name}</h3>
                </div>
              </div>
              <p className="text-sm text-gray-600 text-center">
                {cuisine.count} {cuisine.count === 1 ? 'place' : 'places'}
              </p>
            </button>
          ))}
        </div>
      </div>
    </div>
  );
}
