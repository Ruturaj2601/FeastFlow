import { Search, MapPin } from 'lucide-react';
import { useState } from 'react';
import { Location } from '../Header/LocationDropdown';

interface HeroSectionProps {
  onSearch: (term: string) => void;
  currentLocation: Location;
}

export function HeroSection({ onSearch, currentLocation }: HeroSectionProps) {
  const [searchTerm, setSearchTerm] = useState('');

  const handleSearch = (e: React.FormEvent) => {
    e.preventDefault();
    onSearch(searchTerm);
  };

  return (
    <div className="relative bg-gradient-to-br from-rose-500 via-pink-500 to-red-600 overflow-hidden">
      <div className="absolute inset-0 bg-black opacity-10"></div>

      <div className="absolute inset-0">
        <div className="absolute top-20 left-10 w-72 h-72 bg-white opacity-5 rounded-full blur-3xl"></div>
        <div className="absolute bottom-20 right-10 w-96 h-96 bg-white opacity-5 rounded-full blur-3xl"></div>
      </div>

      <div className="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-20">
        <div className="text-center space-y-8">
          <div className="space-y-4">
            <h1 className="text-5xl md:text-6xl lg:text-7xl font-bold text-white drop-shadow-lg">
              Discover the best food & drinks
            </h1>
            <p className="text-xl md:text-2xl text-white/90 font-medium">
              in your city
            </p>
          </div>

          <form onSubmit={handleSearch} className="max-w-3xl mx-auto">
            <div className="bg-white rounded-2xl shadow-2xl p-3 flex flex-col sm:flex-row gap-3">
              <div className="flex-1 flex items-center gap-3 px-4 py-2 border-r border-gray-200">
                <MapPin className="w-5 h-5 text-rose-500 flex-shrink-0" />
                <div className="flex-1">
                  <p className="text-gray-800 font-medium">{currentLocation.city}</p>
                  <p className="text-xs text-gray-500">{currentLocation.state}, {currentLocation.country}</p>
                </div>
              </div>

              <div className="flex-1 flex items-center gap-3 px-4 py-2">
                <Search className="w-5 h-5 text-gray-400 flex-shrink-0" />
                <input
                  type="text"
                  placeholder="Search for restaurant, cuisine or dish"
                  value={searchTerm}
                  onChange={(e) => setSearchTerm(e.target.value)}
                  className="flex-1 outline-none text-gray-800"
                />
              </div>

              <button
                type="submit"
                className="bg-rose-500 text-white px-8 py-3 rounded-xl font-semibold hover:bg-rose-600 transition-colors whitespace-nowrap"
              >
                Search
              </button>
            </div>
          </form>

          <div className="flex flex-wrap items-center justify-center gap-4 text-white/90">
            <span className="font-medium">Popular searches:</span>
            {['Maharashtrian', 'Parsi', 'Seafood', 'Street Food', 'South Indian'].map((item) => (
              <button
                key={item}
                onClick={() => onSearch(item)}
                className="px-4 py-2 bg-white/20 backdrop-blur-sm rounded-full hover:bg-white/30 transition-colors"
              >
                {item}
              </button>
            ))}
          </div>
        </div>
      </div>

      <div className="absolute bottom-0 left-0 right-0 h-16 bg-gradient-to-t from-white to-transparent"></div>
    </div>
  );
}
