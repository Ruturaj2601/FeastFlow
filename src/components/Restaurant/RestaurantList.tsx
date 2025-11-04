import { useEffect, useState } from 'react';
import { supabase } from '../../lib/supabase';
import { RestaurantCard } from './RestaurantCard';
import { Search, Filter, MapPin, Navigation } from 'lucide-react';
import { getCurrentLocation, calculateDistance, formatDistance, DEFAULT_LOCATION, Coordinates } from '../../utils/geolocation';

interface Restaurant {
  id: string;
  name: string;
  description: string;
  image_url: string | null;
  cuisine_type: string;
  rating: number;
  delivery_time: number;
  minimum_order: number;
  delivery_fee: number;
  is_active: boolean;
  latitude: number | null;
  longitude: number | null;
  address: string | null;
  city: string | null;
  distance?: number;
}

interface RestaurantListProps {
  onSelectRestaurant: (restaurantId: string) => void;
  selectedCity?: string;
  excludeIds?: string[];
}

export function RestaurantList({ onSelectRestaurant, selectedCity, excludeIds = [] }: RestaurantListProps) {
  const [restaurants, setRestaurants] = useState<Restaurant[]>([]);
  const [filteredRestaurants, setFilteredRestaurants] = useState<Restaurant[]>([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState('');
  const [selectedCuisine, setSelectedCuisine] = useState('all');
  const [userLocation, setUserLocation] = useState<Coordinates | null>(null);
  const [locationError, setLocationError] = useState<string | null>(null);
  const [sortByDistance, setSortByDistance] = useState(false);
  const [maxDistance, setMaxDistance] = useState<number>(50);

  useEffect(() => {
    fetchUserLocation();
    fetchRestaurants();
  }, [selectedCity]);

  useEffect(() => {
    filterRestaurants();
  }, [searchTerm, selectedCuisine, restaurants, sortByDistance, maxDistance, userLocation, excludeIds]);

  const fetchUserLocation = async () => {
    try {
      const location = await getCurrentLocation();
      setUserLocation(location);
      setLocationError(null);
    } catch (error) {
      console.error('Error getting location:', error);
      setLocationError('Unable to get your location');
      setUserLocation(DEFAULT_LOCATION);
    }
  };

  const fetchRestaurants = async () => {
    try {
      let query = supabase
        .from('restaurants')
        .select(`
          *,
          menu_items!inner(id)
        `)
        .eq('is_active', true);

      if (selectedCity) {
        query = query.eq('city', selectedCity);
      }

      const { data, error } = await query.order('rating', { ascending: false });

      if (error) throw error;

      const uniqueRestaurants = (data || []).reduce((acc: any[], curr) => {
        if (!acc.find(r => r.id === curr.id)) {
          acc.push(curr);
        }
        return acc;
      }, []);

      const restaurantsWithDistance = uniqueRestaurants.map((restaurant) => {
        if (restaurant.latitude && restaurant.longitude && userLocation) {
          const distance = calculateDistance(
            userLocation.latitude,
            userLocation.longitude,
            restaurant.latitude,
            restaurant.longitude
          );
          return { ...restaurant, distance };
        }
        return restaurant;
      });

      setRestaurants(restaurantsWithDistance);
      setFilteredRestaurants(restaurantsWithDistance);
    } catch (error) {
      console.error('Error fetching restaurants:', error);
    } finally {
      setLoading(false);
    }
  };

  const filterRestaurants = () => {
    let filtered = restaurants.filter(r => !excludeIds.includes(r.id));

    if (searchTerm) {
      filtered = filtered.filter(
        (r) =>
          r.name.toLowerCase().includes(searchTerm.toLowerCase()) ||
          r.cuisine_type.toLowerCase().includes(searchTerm.toLowerCase())
      );
    }

    if (selectedCuisine !== 'all') {
      filtered = filtered.filter((r) => r.cuisine_type === selectedCuisine);
    }

    if (maxDistance < 50) {
      filtered = filtered.filter((r) => {
        if (r.distance === undefined) return true;
        return r.distance <= maxDistance;
      });
    }

    if (sortByDistance && userLocation) {
      filtered = [...filtered].sort((a, b) => {
        if (a.distance === undefined) return 1;
        if (b.distance === undefined) return -1;
        return a.distance - b.distance;
      });
    }

    setFilteredRestaurants(filtered);
  };

  const cuisineTypes = Array.from(new Set(restaurants.map((r) => r.cuisine_type)));

  if (loading) {
    return (
      <div className="flex items-center justify-center min-h-[400px]">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-orange-500"></div>
      </div>
    );
  }

  return (
    <div className="space-y-6">

      <div className="flex flex-col sm:flex-row gap-4">
        <div className="flex-1 relative">
          <Search className="absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400 w-5 h-5" />
          <input
            type="text"
            placeholder="Search restaurants or cuisines..."
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-transparent transition-all"
          />
        </div>

        <div className="relative">
          <Filter className="absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400 w-5 h-5" />
          <select
            value={selectedCuisine}
            onChange={(e) => setSelectedCuisine(e.target.value)}
            className="pl-10 pr-8 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-transparent transition-all appearance-none bg-white cursor-pointer"
          >
            <option value="all">All Cuisines</option>
            {cuisineTypes.map((cuisine) => (
              <option key={cuisine} value={cuisine}>
                {cuisine}
              </option>
            ))}
          </select>
        </div>
      </div>

      {filteredRestaurants.length === 0 ? (
        <div className="text-center py-12">
          <p className="text-gray-600">No restaurants found matching your criteria.</p>
        </div>
      ) : (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          {filteredRestaurants.map((restaurant) => (
            <RestaurantCard
              key={restaurant.id}
              restaurant={restaurant}
              onClick={() => onSelectRestaurant(restaurant.id)}
            />
          ))}
        </div>
      )}
    </div>
  );
}
