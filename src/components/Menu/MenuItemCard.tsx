import { Plus, Leaf, Flame } from 'lucide-react';

interface MenuItem {
  id: string;
  name: string;
  description: string;
  price: number;
  image_url: string | null;
  category: string;
  is_vegetarian: boolean;
  is_vegan: boolean;
  spice_level: number;
}

interface MenuItemCardProps {
  item: MenuItem;
  onAddToCart: (item: MenuItem) => void;
}

export function MenuItemCard({ item, onAddToCart }: MenuItemCardProps) {
  return (
    <div className="bg-white rounded-xl shadow-md overflow-hidden hover:shadow-lg transition-shadow">
      <div className="flex gap-4 p-4">
        <div className="flex-1">
          <div className="flex items-start justify-between mb-2">
            <div className="flex-1">
              <h4 className="font-semibold text-gray-800 mb-1">{item.name}</h4>
              <p className="text-sm text-gray-600 line-clamp-2 mb-2">{item.description}</p>
            </div>
          </div>

          <div className="flex items-center gap-2 mb-3">
            {item.is_vegan && (
              <span className="flex items-center gap-1 bg-green-100 text-green-700 text-xs font-medium px-2 py-1 rounded-full">
                <Leaf className="w-3 h-3" />
                Vegan
              </span>
            )}
            {item.is_vegetarian && !item.is_vegan && (
              <span className="flex items-center gap-1 bg-green-100 text-green-700 text-xs font-medium px-2 py-1 rounded-full">
                <Leaf className="w-3 h-3" />
                Vegetarian
              </span>
            )}
            {item.spice_level > 0 && (
              <span className="flex items-center gap-1 bg-red-100 text-red-700 text-xs font-medium px-2 py-1 rounded-full">
                {Array.from({ length: item.spice_level }).map((_, i) => (
                  <Flame key={i} className="w-3 h-3 fill-current" />
                ))}
              </span>
            )}
          </div>

          <div className="flex items-center justify-between">
            <span className="text-lg font-bold text-orange-500">${item.price.toFixed(2)}</span>
            <button
              onClick={() => onAddToCart(item)}
              className="flex items-center gap-2 bg-orange-500 text-white px-4 py-2 rounded-lg hover:bg-orange-600 transition-colors font-medium"
            >
              <Plus className="w-4 h-4" />
              Add
            </button>
          </div>
        </div>

        {item.image_url && (
          <div className="w-24 h-24 rounded-lg overflow-hidden bg-gray-200 flex-shrink-0">
            <img src={item.image_url} alt={item.name} className="w-full h-full object-cover" />
          </div>
        )}
      </div>
    </div>
  );
}
