import { Clock, Star, MapPin, Tag } from 'lucide-react';
import { formatDistance } from '../../utils/geolocation';

interface RestaurantCardProps {
  restaurant: {
    id: string;
    name: string;
    description: string;
    image_url: string | null;
    cuisine_type: string;
    rating: number;
    delivery_time: number;
    minimum_order: number;
    delivery_fee: number;
    distance?: number;
  };
  onClick: () => void;
}

export function RestaurantCard({ restaurant, onClick }: RestaurantCardProps) {
  return (
    <div
      onClick={onClick}
      className="bg-white rounded-2xl overflow-hidden cursor-pointer hover:shadow-2xl transition-all duration-300 border border-gray-100 group"
    >
      <div className="relative h-52 overflow-hidden">
        {restaurant.image_url ? (
          <img
            src={restaurant.image_url}
            alt={restaurant.name}
            className="w-full h-full object-cover group-hover:scale-110 transition-transform duration-500"
          />
        ) : (
          <div className="w-full h-full flex items-center justify-center bg-gradient-to-br from-rose-100 to-red-100 text-gray-400">
            No Image
          </div>
        )}

        <div className="absolute top-3 right-3 bg-white/95 backdrop-blur-sm px-3 py-1.5 rounded-lg shadow-lg flex items-center gap-1.5">
          <Star className="w-4 h-4 fill-amber-400 text-amber-400" />
          <span className="font-bold text-gray-800">{restaurant.rating.toFixed(1)}</span>
        </div>

        {restaurant.delivery_fee === 0 && (
          <div className="absolute top-3 left-3 bg-green-500 text-white px-3 py-1 rounded-full text-xs font-bold">
            FREE DELIVERY
          </div>
        )}
      </div>

      <div className="p-5">
        <div className="mb-3">
          <h3 className="text-xl font-bold text-gray-900 mb-1 group-hover:text-rose-600 transition-colors">
            {restaurant.name}
          </h3>
          <div className="flex items-center gap-2 text-sm text-gray-500">
            <span>{restaurant.cuisine_type}</span>
            <span>•</span>
            <span>${restaurant.minimum_order.toFixed(0)}+ min</span>
          </div>
        </div>

        <div className="flex items-center justify-between text-sm">
          <div className="flex items-center gap-4">
            <div className="flex items-center gap-1.5 text-gray-600">
              <Clock className="w-4 h-4" />
              <span className="font-medium">{restaurant.delivery_time} min</span>
            </div>

            {restaurant.distance !== undefined && (
              <div className="flex items-center gap-1.5 text-gray-600">
                <MapPin className="w-4 h-4" />
                <span className="font-medium">{formatDistance(restaurant.distance)}</span>
              </div>
            )}
          </div>

          {restaurant.delivery_fee > 0 && (
            <div className="flex items-center gap-1 text-gray-600">
              <Tag className="w-4 h-4" />
              <span className="font-medium">${restaurant.delivery_fee.toFixed(2)}</span>
            </div>
          )}
        </div>

        <div className="mt-4 pt-4 border-t border-gray-100">
          <div className="flex items-center gap-2">
            <div className="flex-1 flex items-center gap-1 text-xs text-gray-500">
              <div className="w-2 h-2 rounded-full bg-green-500"></div>
              <span>Available</span>
            </div>
            <button className="text-rose-500 font-semibold text-sm hover:text-rose-600 transition-colors">
              Order Now →
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}
