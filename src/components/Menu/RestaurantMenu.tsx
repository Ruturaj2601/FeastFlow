import { useEffect, useState } from 'react';
import { supabase } from '../../lib/supabase';
import { MenuItemCard } from './MenuItemCard';
import { useCart } from '../../contexts/CartContext';
import { ArrowLeft, Star, Clock, DollarSign } from 'lucide-react';

interface MenuItem {
  id: string;
  restaurant_id: string;
  name: string;
  description: string;
  price: number;
  image_url: string | null;
  category: string;
  is_available: boolean;
  is_vegetarian: boolean;
  is_vegan: boolean;
  spice_level: number;
}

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
}

interface RestaurantMenuProps {
  restaurantId: string;
  onBack: () => void;
}

export function RestaurantMenu({ restaurantId, onBack }: RestaurantMenuProps) {
  const [restaurant, setRestaurant] = useState<Restaurant | null>(null);
  const [menuItems, setMenuItems] = useState<MenuItem[]>([]);
  const [loading, setLoading] = useState(true);
  const [selectedCategory, setSelectedCategory] = useState('all');
  const { addItem } = useCart();

  useEffect(() => {
    fetchRestaurantAndMenu();
  }, [restaurantId]);

  const fetchRestaurantAndMenu = async () => {
    try {
      const [restaurantResult, menuResult] = await Promise.all([
        supabase.from('restaurants').select('*').eq('id', restaurantId).single(),
        supabase
          .from('menu_items')
          .select('*')
          .eq('restaurant_id', restaurantId)
          .eq('is_available', true)
          .order('category'),
      ]);

      if (restaurantResult.error) throw restaurantResult.error;
      if (menuResult.error) throw menuResult.error;

      setRestaurant(restaurantResult.data);
      setMenuItems(menuResult.data || []);
    } catch (error) {
      console.error('Error fetching menu:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleAddToCart = (item: MenuItem) => {
    if (!restaurant) return;

    addItem({
      menuItemId: item.id,
      name: item.name,
      price: item.price,
      imageUrl: item.image_url,
      restaurantId: restaurant.id,
      restaurantName: restaurant.name,
    });
  };

  const categories = Array.from(new Set(menuItems.map((item) => item.category)));
  const filteredItems =
    selectedCategory === 'all'
      ? menuItems
      : menuItems.filter((item) => item.category === selectedCategory);

  if (loading) {
    return (
      <div className="flex items-center justify-center min-h-[400px]">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-orange-500"></div>
      </div>
    );
  }

  if (!restaurant) {
    return (
      <div className="text-center py-12">
        <p className="text-gray-600">Restaurant not found.</p>
        <button onClick={onBack} className="mt-4 text-orange-500 hover:text-orange-600">
          Go Back
        </button>
      </div>
    );
  }

  return (
    <div className="space-y-6">
      <button
        onClick={onBack}
        className="flex items-center gap-2 text-gray-600 hover:text-gray-800 transition-colors"
      >
        <ArrowLeft className="w-5 h-5" />
        Back to Restaurants
      </button>

      <div className="bg-white rounded-xl shadow-md overflow-hidden">
        {restaurant.image_url && (
          <div className="h-64 overflow-hidden bg-gray-200">
            <img
              src={restaurant.image_url}
              alt={restaurant.name}
              className="w-full h-full object-cover"
            />
          </div>
        )}

        <div className="p-6">
          <h1 className="text-3xl font-bold text-gray-800 mb-2">{restaurant.name}</h1>
          <p className="text-gray-600 mb-4">{restaurant.description}</p>

          <div className="flex flex-wrap items-center gap-4 text-sm">
            <div className="flex items-center gap-1 text-yellow-500">
              <Star className="w-5 h-5 fill-current" />
              <span className="font-semibold text-gray-800">{restaurant.rating.toFixed(1)}</span>
            </div>

            <div className="flex items-center gap-1 text-gray-600">
              <Clock className="w-5 h-5" />
              <span>{restaurant.delivery_time} min</span>
            </div>

            <div className="flex items-center gap-1 text-gray-600">
              <DollarSign className="w-5 h-5" />
              <span>${restaurant.delivery_fee.toFixed(2)} delivery</span>
            </div>

            <span className="inline-block bg-orange-100 text-orange-600 font-semibold px-3 py-1 rounded-full">
              {restaurant.cuisine_type}
            </span>
          </div>
        </div>
      </div>

      <div className="flex gap-2 overflow-x-auto pb-2">
        <button
          onClick={() => setSelectedCategory('all')}
          className={`px-4 py-2 rounded-lg font-medium whitespace-nowrap transition-colors ${
            selectedCategory === 'all'
              ? 'bg-orange-500 text-white'
              : 'bg-white text-gray-700 hover:bg-gray-50'
          }`}
        >
          All Items
        </button>
        {categories.map((category) => (
          <button
            key={category}
            onClick={() => setSelectedCategory(category)}
            className={`px-4 py-2 rounded-lg font-medium whitespace-nowrap transition-colors ${
              selectedCategory === category
                ? 'bg-orange-500 text-white'
                : 'bg-white text-gray-700 hover:bg-gray-50'
            }`}
          >
            {category}
          </button>
        ))}
      </div>

      <div className="space-y-4">
        {filteredItems.length === 0 ? (
          <div className="text-center py-12 bg-white rounded-xl">
            <p className="text-gray-600">No items available in this category.</p>
          </div>
        ) : (
          filteredItems.map((item) => (
            <MenuItemCard key={item.id} item={item} onAddToCart={handleAddToCart} />
          ))
        )}
      </div>
    </div>
  );
}
