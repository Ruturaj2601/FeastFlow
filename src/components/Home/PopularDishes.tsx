import { useEffect, useState } from 'react';
import { supabase } from '../../lib/supabase';
import { Star, Clock } from 'lucide-react';

interface Dish {
  id: string;
  name: string;
  description: string;
  price: number;
  image_url: string | null;
  restaurant_id: string;
  restaurants: {
    name: string;
    rating: number;
    delivery_time: number;
  };
}

interface PopularDishesProps {
  onOrderClick: (restaurantId: string) => void;
}

export function PopularDishes({ onOrderClick }: PopularDishesProps) {
  const [dishes, setDishes] = useState<Dish[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetchPopularDishes();
  }, []);

  const fetchPopularDishes = async () => {
    try {
      const { data, error } = await supabase
        .from('menu_items')
        .select(`
          *,
          restaurants:restaurant_id (
            name,
            rating,
            delivery_time
          )
        `)
        .eq('is_available', true)
        .limit(6);

      if (error) throw error;
      setDishes(data || []);
    } catch (error) {
      console.error('Error fetching popular dishes:', error);
    } finally {
      setLoading(false);
    }
  };

  if (loading) {
    return (
      <div className="py-16 bg-white">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
          <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-rose-500 mx-auto"></div>
        </div>
      </div>
    );
  }

  if (dishes.length === 0) return null;

  return (
    <div className="py-16 bg-white">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="text-center mb-12">
          <h2 className="text-4xl font-bold text-gray-900 mb-4">Popular Dishes</h2>
          <p className="text-lg text-gray-600 max-w-2xl mx-auto">
            Try our most ordered and loved dishes
          </p>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-8">
          {dishes.map((dish) => (
            <div
              key={dish.id}
              className="group bg-white rounded-2xl shadow-md hover:shadow-2xl transition-all overflow-hidden"
            >
              <div className="relative h-56 overflow-hidden">
                <img
                  src={dish.image_url || 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg?w=400'}
                  alt={dish.name}
                  className="w-full h-full object-cover group-hover:scale-110 transition-transform duration-300"
                />
                <div className="absolute inset-0 bg-gradient-to-t from-black/60 to-transparent"></div>
                <div className="absolute bottom-4 left-4 right-4">
                  <h3 className="text-xl font-bold text-white mb-1">{dish.name}</h3>
                  <p className="text-sm text-white/90">{dish.restaurants.name}</p>
                </div>
              </div>

              <div className="p-6">
                <p className="text-gray-600 text-sm mb-4 line-clamp-2">{dish.description}</p>

                <div className="flex items-center gap-4 mb-4 text-sm text-gray-600">
                  <div className="flex items-center gap-1">
                    <Star className="w-4 h-4 fill-amber-400 text-amber-400" />
                    <span className="font-semibold">{dish.restaurants.rating}</span>
                  </div>
                  <div className="flex items-center gap-1">
                    <Clock className="w-4 h-4" />
                    <span>{dish.restaurants.delivery_time} mins</span>
                  </div>
                </div>

                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-2xl font-bold text-rose-600">₹{dish.price}</p>
                  </div>
                  <button
                    onClick={() => onOrderClick(dish.restaurant_id)}
                    className="bg-rose-500 text-white px-6 py-2.5 rounded-lg font-semibold hover:bg-rose-600 transition-colors"
                  >
                    Order Now
                  </button>
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}
