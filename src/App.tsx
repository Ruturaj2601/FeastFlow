import { useState, useRef } from 'react';
import { AuthProvider, useAuth } from './contexts/AuthContext';
import { CartProvider } from './contexts/CartContext';
import { FavoritesProvider } from './contexts/FavoritesContext';
import { LoginForm } from './components/Auth/LoginForm';
import { SignUpForm } from './components/Auth/SignUpForm';
import { Header } from './components/Header/Header';
import { HeroSection } from './components/Home/HeroSection';
import { HowItWorks } from './components/Home/HowItWorks';
import { PopularDishes } from './components/Home/PopularDishes';
import { CollectionsBanner } from './components/Home/CollectionsBanner';
import { MobileAppSection } from './components/Home/MobileAppSection';
import { RestaurantList } from './components/Restaurant/RestaurantList';
import { RestaurantMenu } from './components/Menu/RestaurantMenu';
import { Cart } from './components/Cart/Cart';
import { RecommendedRestaurants } from './components/Recommendations/RecommendedRestaurants';
import { OrderHistory } from './components/Orders/OrderHistory';
import { Footer } from './components/Footer/Footer';
import { MAHARASHTRA_LOCATIONS, Location } from './components/Header/LocationDropdown';
import { PaymentGateway } from './components/Payment/PaymentGateway';
import { OrderSimulation } from './components/Orders/OrderSimulation';
import { useCart } from './contexts/CartContext';

type View = 'home' | 'menu' | 'payment' | 'order-simulation' | 'favorites' | 'orders';

function AppContent() {
  const { user, loading } = useAuth();
  const { getTotalAmount, clearCart } = useCart();
  const [isLoginForm, setIsLoginForm] = useState(true);
  const [view, setView] = useState<View>('home');
  const [selectedRestaurantId, setSelectedRestaurantId] = useState<string>('');
  const [selectedRestaurantName, setSelectedRestaurantName] = useState<string>('');
  const [isCartOpen, setIsCartOpen] = useState(false);
  const [searchTerm, setSearchTerm] = useState('');
  const [selectedLocation, setSelectedLocation] = useState<Location>(MAHARASHTRA_LOCATIONS[0]);
  const [recommendedIds, setRecommendedIds] = useState<string[]>([]);
  const restaurantListRef = useRef<HTMLDivElement>(null);

  const handleSelectRestaurant = (restaurantId: string) => {
    setSelectedRestaurantId(restaurantId);
    setView('menu');
  };

  const handleBackToHome = () => {
    setView('home');
    setSelectedRestaurantId('');
    setSelectedRestaurantName('');
    setSearchTerm('');
  };

  const handleSearch = (term: string) => {
    setSearchTerm(term);
    if (restaurantListRef.current) {
      restaurantListRef.current.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }
  };


  const handleLocationChange = (location: Location) => {
    setSelectedLocation(location);
    setSearchTerm('');
  };

  const handleFavoritesClick = () => {
    setView('favorites');
  };

  const handleOrdersClick = () => {
    setView('orders');
  };

  const handleCheckout = () => {
    setIsCartOpen(false);
    setView('payment');
  };

  const handlePaymentSuccess = () => {
    setView('order-simulation');
  };

  const handleOrderComplete = () => {
    clearCart();
    setView('home');
    setSelectedRestaurantId('');
    setSelectedRestaurantName('');
    setSearchTerm('');
  };

  if (loading) {
    return (
      <div className="min-h-screen bg-gradient-to-br from-orange-50 to-red-50 flex items-center justify-center">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-orange-500"></div>
      </div>
    );
  }

  if (!user) {
    return (
      <div className="min-h-screen bg-gradient-to-br from-rose-50 via-pink-50 to-red-50 flex items-center justify-center p-4">
        {isLoginForm ? (
          <LoginForm
            onToggleForm={() => setIsLoginForm(false)}
            onSuccess={() => setView('home')}
          />
        ) : (
          <SignUpForm
            onToggleForm={() => setIsLoginForm(true)}
            onSuccess={() => setView('home')}
          />
        )}
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gray-50">
      <Header
        onCartClick={() => setIsCartOpen(true)}
        onLogoClick={handleBackToHome}
        onFavoritesClick={handleFavoritesClick}
        onOrdersClick={handleOrdersClick}
        onSelectRestaurant={handleSelectRestaurant}
        currentLocation={selectedLocation}
        onLocationChange={handleLocationChange}
      />

      <Cart isOpen={isCartOpen} onClose={() => setIsCartOpen(false)} onCheckout={handleCheckout} />

      {view === 'home' ? (
        <>
          <HeroSection
            onSearch={handleSearch}
            currentLocation={selectedLocation}
          />

          <HowItWorks />

          <PopularDishes onOrderClick={handleSelectRestaurant} />

          <CollectionsBanner />

          <div className="bg-white py-12">
            <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
              <div ref={restaurantListRef}>
                <RecommendedRestaurants
                  onSelectRestaurant={handleSelectRestaurant}
                  selectedCity={selectedLocation.city}
                  onRecommendedIdsChange={setRecommendedIds}
                />
              </div>

              <div className="mt-16">
                <div className="mb-8">
                  <h2 className="text-3xl font-bold text-gray-900 mb-2">
                    All Restaurants in {selectedLocation.city}
                  </h2>
                  <p className="text-gray-600">
                    Browse our complete selection of restaurants
                  </p>
                </div>
                <RestaurantList
                  onSelectRestaurant={handleSelectRestaurant}
                  selectedCity={selectedLocation.city}
                  excludeIds={recommendedIds}
                />
              </div>
            </div>
          </div>

          <MobileAppSection />

          <Footer />
        </>
      ) : view === 'menu' && selectedRestaurantId ? (
        <main className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
          <RestaurantMenu restaurantId={selectedRestaurantId} onBack={handleBackToHome} />
        </main>
      ) : view === 'favorites' ? (
        <main className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
          <div className="mb-6">
            <button
              onClick={handleBackToHome}
              className="text-rose-500 hover:text-rose-600 font-semibold"
            >
              ← Back to Home
            </button>
          </div>
          <h1 className="text-3xl font-bold text-gray-900 mb-8">Your Favorites</h1>
          <RestaurantList
            onSelectRestaurant={handleSelectRestaurant}
            selectedCity={selectedLocation.city}
          />
        </main>
      ) : view === 'orders' ? (
        <OrderHistory onBack={handleBackToHome} />
      ) : null}

      {view === 'payment' && (
        <PaymentGateway
          amount={getTotalAmount()}
          onSuccess={handlePaymentSuccess}
          onCancel={() => setView('home')}
        />
      )}

      {view === 'order-simulation' && (
        <OrderSimulation
          orderId={`ORD${Date.now()}`}
          restaurantName={selectedRestaurantName || 'Restaurant'}
          onComplete={handleOrderComplete}
        />
      )}
    </div>
  );
}

function App() {
  return (
    <AuthProvider>
      <FavoritesProvider>
        <CartProvider>
          <AppContent />
        </CartProvider>
      </FavoritesProvider>
    </AuthProvider>
  );
}

export default App;
