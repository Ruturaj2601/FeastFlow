import { useState, useRef, useEffect } from 'react';
import { MapPin, ChevronDown, Check } from 'lucide-react';

export interface Location {
  city: string;
  state: string;
  country: string;
  latitude: number;
  longitude: number;
}

export const MAHARASHTRA_LOCATIONS: Location[] = [
  { city: 'Mumbai', state: 'Maharashtra', country: 'India', latitude: 19.0760, longitude: 72.8777 },
  { city: 'Pune', state: 'Maharashtra', country: 'India', latitude: 18.5204, longitude: 73.8567 },
  { city: 'Nagpur', state: 'Maharashtra', country: 'India', latitude: 21.1458, longitude: 79.0882 },
  { city: 'Nashik', state: 'Maharashtra', country: 'India', latitude: 19.9975, longitude: 73.7898 },
  { city: 'Aurangabad', state: 'Maharashtra', country: 'India', latitude: 19.8762, longitude: 75.3433 },
];

interface LocationDropdownProps {
  currentLocation: Location;
  onLocationChange: (location: Location) => void;
}

export function LocationDropdown({ currentLocation, onLocationChange }: LocationDropdownProps) {
  const [isOpen, setIsOpen] = useState(false);
  const dropdownRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    function handleClickOutside(event: MouseEvent) {
      if (dropdownRef.current && !dropdownRef.current.contains(event.target as Node)) {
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

  const handleLocationSelect = (location: Location) => {
    onLocationChange(location);
    setIsOpen(false);
  };

  return (
    <div className="relative" ref={dropdownRef}>
      <button
        onClick={() => setIsOpen(!isOpen)}
        className="flex items-center gap-2 px-4 py-2 rounded-lg hover:bg-gray-50 transition-colors group"
      >
        <MapPin className="w-5 h-5 text-rose-500" />
        <div className="hidden md:block text-left">
          <p className="text-sm font-semibold text-gray-900">{currentLocation.city}</p>
          <p className="text-xs text-gray-500">
            {currentLocation.state}, {currentLocation.country}
          </p>
        </div>
        <ChevronDown
          className={`w-4 h-4 text-gray-500 transition-transform duration-200 ${
            isOpen ? 'rotate-180' : ''
          }`}
        />
      </button>

      {isOpen && (
        <div className="absolute top-full left-0 mt-2 w-80 bg-white rounded-xl shadow-2xl border border-gray-200 z-50 overflow-hidden animate-in fade-in slide-in-from-top-2 duration-200">
          <div className="p-4 bg-gradient-to-r from-rose-500 to-red-600 text-white">
            <h3 className="font-bold text-lg">Select Your Location</h3>
            <p className="text-sm text-white/90">Choose a city in Maharashtra, India</p>
          </div>

          <div className="max-h-96 overflow-y-auto">
            {MAHARASHTRA_LOCATIONS.map((location) => {
              const isSelected =
                location.city === currentLocation.city &&
                location.state === currentLocation.state;

              return (
                <button
                  key={`${location.city}-${location.state}`}
                  onClick={() => handleLocationSelect(location)}
                  className={`w-full px-4 py-3 flex items-center gap-3 hover:bg-rose-50 transition-colors ${
                    isSelected ? 'bg-rose-50' : ''
                  }`}
                >
                  <MapPin
                    className={`w-5 h-5 flex-shrink-0 ${
                      isSelected ? 'text-rose-500' : 'text-gray-400'
                    }`}
                  />
                  <div className="flex-1 text-left">
                    <p
                      className={`font-semibold ${
                        isSelected ? 'text-rose-600' : 'text-gray-900'
                      }`}
                    >
                      {location.city}
                    </p>
                    <p className="text-sm text-gray-500">
                      {location.state}, {location.country}
                    </p>
                  </div>
                  {isSelected && (
                    <Check className="w-5 h-5 text-rose-500 flex-shrink-0" />
                  )}
                </button>
              );
            })}
          </div>

          <div className="p-3 bg-gray-50 border-t border-gray-200">
            <p className="text-xs text-gray-600 text-center">
              Currently showing restaurants in selected city
            </p>
          </div>
        </div>
      )}
    </div>
  );
}
