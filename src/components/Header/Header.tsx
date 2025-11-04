import { ShoppingCart, User, LogOut, Heart, Package } from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useCart } from '../../contexts/CartContext';
import { useFavorites } from '../../contexts/FavoritesContext';
import { LocationDropdown, Location } from './LocationDropdown';
import { SearchBar } from './SearchBar';

interface HeaderProps {
  onCartClick: () => void;
  onLogoClick: () => void;
  onFavoritesClick: () => void;
  onOrdersClick: () => void;
  onSelectRestaurant: (restaurantId: string) => void;
  currentLocation: Location;
  onLocationChange: (location: Location) => void;
}

export function Header({ onCartClick, onLogoClick, onFavoritesClick, onOrdersClick, onSelectRestaurant, currentLocation, onLocationChange }: HeaderProps) {
  const { user, signOut } = useAuth();
  const { getItemCount } = useCart();
  const { favorites } = useFavorites();
  const itemCount = getItemCount();

  return (
    <header className="bg-white border-b border-gray-200 sticky top-0 z-40 shadow-sm">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex items-center justify-between h-20">
          <div className="flex items-center gap-6">
            <button
              onClick={onLogoClick}
              className="flex items-center gap-2 hover:opacity-80 transition-opacity"
            >
              <span className="text-3xl font-bold bg-gradient-to-r from-rose-500 to-red-600 bg-clip-text text-transparent">FeastFlow</span>
            </button>

            <div className="hidden lg:block h-8 w-px bg-gray-300"></div>

            <LocationDropdown
              currentLocation={currentLocation}
              onLocationChange={onLocationChange}
            />
          </div>

          <div className="flex items-center gap-6">
            <SearchBar
              currentCity={currentLocation.city}
              onSelectRestaurant={onSelectRestaurant}
            />

            {user && (
              <>
                <button
                  onClick={onFavoritesClick}
                  className="hidden md:flex items-center gap-2 text-gray-600 hover:text-gray-900 transition-colors relative"
                >
                  <Heart className="w-5 h-5" />
                  <span className="font-medium">Favorites</span>
                  {favorites.length > 0 && (
                    <span className="absolute -top-1 -right-1 bg-rose-500 text-white text-xs font-bold rounded-full w-5 h-5 flex items-center justify-center">
                      {favorites.length}
                    </span>
                  )}
                </button>

                <button
                  onClick={onOrdersClick}
                  className="hidden md:flex items-center gap-2 text-gray-600 hover:text-gray-900 transition-colors"
                >
                  <Package className="w-5 h-5" />
                  <span className="font-medium">Orders</span>
                </button>
              </>
            )}

            <button
              onClick={onCartClick}
              className="relative p-2 hover:bg-gray-50 rounded-full transition-colors"
            >
              <ShoppingCart className="w-6 h-6 text-gray-700" />
              {itemCount > 0 && (
                <span className="absolute -top-1 -right-1 bg-rose-500 text-white text-xs font-bold rounded-full w-5 h-5 flex items-center justify-center">
                  {itemCount}
                </span>
              )}
            </button>

            {user && (
              <div className="flex items-center gap-4">
                <div className="hidden sm:flex items-center gap-2">
                  <div className="w-10 h-10 bg-gradient-to-br from-rose-500 to-red-600 rounded-full flex items-center justify-center">
                    <User className="w-5 h-5 text-white" />
                  </div>
                  <div className="hidden lg:block">
                    <p className="text-sm font-semibold text-gray-800">
                      {user.email?.split('@')[0]}
                    </p>
                    <p className="text-xs text-gray-500">Member</p>
                  </div>
                </div>
                <button
                  onClick={() => signOut()}
                  className="text-gray-600 hover:text-gray-900 transition-colors"
                  title="Logout"
                >
                  <LogOut className="w-5 h-5" />
                </button>
              </div>
            )}
          </div>
        </div>
      </div>
    </header>
  );
}
