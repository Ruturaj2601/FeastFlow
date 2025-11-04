import { useState, useRef, useEffect } from 'react';
import { Search, X } from 'lucide-react';
import { supabase } from '../../lib/supabase';

interface Restaurant {
  id: string;
  name: string;
  cuisine_type: string;
  city: string;
  rating: number;
}

interface SearchBarProps {
  currentCity: string;
  onSelectRestaurant: (restaurantId: string) => void;
}

export function SearchBar({ currentCity, onSelectRestaurant }: SearchBarProps) {
  const [isOpen, setIsOpen] = useState(false);
  const [searchTerm, setSearchTerm] = useState('');
  const [results, setResults] = useState<Restaurant[]>([]);
  const [loading, setLoading] = useState(false);
  const searchRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    function handleClickOutside(event: MouseEvent) {
      if (searchRef.current && !searchRef.current.contains(event.target as Node)) {
        setIsOpen(false);
      }
    }

    if (isOpen) {
      document.addEventListener('mousedown', handleClickOutside);
    }

    return () => {
      document.removeEventListener('mousedown', handleClickOutside);
    };
  }, [isOpen]);

  useEffect(() => {
    const searchRestaurants = async () => {
      if (searchTerm.length < 2) {
        setResults([]);
        return;
      }

      setLoading(true);
      try {
        const { data, error } = await supabase
          .from('restaurants')
          .select('id, name, cuisine_type, city, rating')
          .eq('is_active', true)
          .eq('city', currentCity)
          .or(`name.ilike.%${searchTerm}%,cuisine_type.ilike.%${searchTerm}%`)
          .order('rating', { ascending: false })
          .limit(8);

        if (error) throw error;
        setResults(data || []);
      } catch (error) {
        console.error('Search error:', error);
        setResults([]);
      } finally {
        setLoading(false);
      }
    };

    const debounce = setTimeout(searchRestaurants, 300);
    return () => clearTimeout(debounce);
  }, [searchTerm, currentCity]);

  const handleSelectRestaurant = (restaurantId: string) => {
    onSelectRestaurant(restaurantId);
    setIsOpen(false);
    setSearchTerm('');
    setResults([]);
  };

  return (
    <div className="relative" ref={searchRef}>
      <button
        onClick={() => setIsOpen(!isOpen)}
        className="hidden md:flex items-center gap-2 text-gray-600 hover:text-gray-900 transition-colors"
      >
        <Search className="w-5 h-5" />
        <span className="font-medium">Search</span>
      </button>

      {isOpen && (
        <div className="absolute top-full right-0 mt-2 w-96 bg-white rounded-xl shadow-2xl border border-gray-200 z-50">
          <div className="p-4">
            <div className="relative">
              <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-5 h-5 text-gray-400" />
              <input
                type="text"
                placeholder={`Search restaurants in ${currentCity}...`}
                value={searchTerm}
                onChange={(e) => setSearchTerm(e.target.value)}
                className="w-full pl-10 pr-10 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-rose-500"
                autoFocus
              />
              {searchTerm && (
                <button
                  onClick={() => {
                    setSearchTerm('');
                    setResults([]);
                  }}
                  className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400"
                >
                  <X className="w-5 h-5" />
                </button>
              )}
            </div>
          </div>

          <div className="max-h-96 overflow-y-auto">
            {loading && (
              <div className="p-8 text-center">
                <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-rose-500 mx-auto"></div>
              </div>
            )}

            {!loading && results.length > 0 && (
              <div className="divide-y">
                {results.map((restaurant) => (
                  <button
                    key={restaurant.id}
                    onClick={() => handleSelectRestaurant(restaurant.id)}
                    className="w-full px-4 py-3 hover:bg-rose-50 transition-colors text-left"
                  >
                    <p className="font-semibold text-gray-900">{restaurant.name}</p>
                    <p className="text-sm text-gray-600">{restaurant.cuisine_type} • {restaurant.city}</p>
                  </button>
                ))}
              </div>
            )}
          </div>
        </div>
      )}
    </div>
  );
}
