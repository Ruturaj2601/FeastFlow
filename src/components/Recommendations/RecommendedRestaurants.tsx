import { useEffect, useState } from 'react';
import { supabase } from '../../lib/supabase';
import { useAuth } from '../../contexts/AuthContext';
import { RestaurantCard } from '../Restaurant/RestaurantCard';
import { Sparkles } from 'lucide-react';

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
}

interface RecommendedRestaurantsProps {
  onSelectRestaurant: (restaurantId: string) => void;
  selectedCity?: string;
  onRecommendedIdsChange?: (ids: string[]) => void;
}

export function RecommendedRestaurants({ onSelectRestaurant, selectedCity, onRecommendedIdsChange }: RecommendedRestaurantsProps) {
  const { user } = useAuth();
  const [recommendations, setRecommendations] = useState<Restaurant[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (user) {
      fetchRecommendations();
    } else {
      fetchPopularRestaurants();
    }
  }, [user, selectedCity]);

  useEffect(() => {
    if (onRecommendedIdsChange) {
      onRecommendedIdsChange(recommendations.map(r => r.id));
    }
  }, [recommendations]);

  const fetchRecommendations = async () => {
    try {
      const { data: orders, error: ordersError } = await supabase
        .from('orders')
        .select('restaurant_id')
        .eq('user_id', user!.id)
        .limit(10);

      if (ordersError) throw ordersError;

      if (orders && orders.length > 0) {
        const orderedRestaurantIds = orders.map((o) => o.restaurant_id);

        const { data: orderedRestaurants, error: resError } = await supabase
          .from('restaurants')
          .select('cuisine_type')
          .in('id', orderedRestaurantIds);

        if (resError) throw resError;

        const favoriteCuisines = orderedRestaurants
          ? [...new Set(orderedRestaurants.map((r) => r.cuisine_type))]
          : [];

        if (favoriteCuisines.length > 0) {
          const { data: recommended, error: recError } = await supabase
            .from('restaurants')
            .select('*')
            .in('cuisine_type', favoriteCuisines)
            .not('id', 'in', `(Rs{orderedRestaurantIds.join(',')})`)
            .eq('is_active', true)
            .order('rating', { ascending: false })
            .limit(3);

          if (!recError && recommended && recommended.length > 0) {
            setRecommendations(recommended);
            setLoading(false);
            return;
          }
        }
      }

      fetchPopularRestaurants();
    } catch (error) {
      console.error('Error fetching recommendations:', error);
      fetchPopularRestaurants();
    }
  };

  const fetchPopularRestaurants = async () => {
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

      const { data, error } = await query
        .order('rating', { ascending: false })
        .limit(3);

      if (error) throw error;

      const uniqueRestaurants = (data || []).reduce((acc: any[], curr) => {
        if (!acc.find(r => r.id === curr.id)) {
          acc.push(curr);
        }
        return acc;
      }, []);

      setRecommendations(uniqueRestaurants);
    } catch (error) {
      console.error('Error fetching popular restaurants:', error);
    } finally {
      setLoading(false);
    }
  };

  if (loading) {
    return (
      <div className="flex items-center justify-center py-8">
        <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-orange-500"></div>
      </div>
    );
  }

  if (recommendations.length === 0) return null;

  return (
    <div className="space-y-4">
      <div className="flex items-center gap-2">
        <Sparkles className="w-6 h-6 text-orange-500" />
        <h2 className="text-2xl font-bold text-gray-800">
          {user ? 'Recommended For You' : 'Popular Restaurants'}
        </h2>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        {recommendations.map((restaurant) => (
          <RestaurantCard
            key={restaurant.id}
            restaurant={restaurant}
            onClick={() => onSelectRestaurant(restaurant.id)}
          />
        ))}
      </div>
    </div>
  );
}
