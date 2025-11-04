export interface Coordinates {
  latitude: number;
  longitude: number;
}

export function calculateDistance(
  lat1: number,
  lon1: number,
  lat2: number,
  lon2: number
): number {
  const earthRadius = 6371;

  const dLat = toRadians(lat2 - lat1);
  const dLon = toRadians(lon2 - lon1);

  const a =
    Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.cos(toRadians(lat1)) *
      Math.cos(toRadians(lat2)) *
      Math.sin(dLon / 2) *
      Math.sin(dLon / 2);

  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));

  return earthRadius * c;
}

function toRadians(degrees: number): number {
  return degrees * (Math.PI / 180);
}

export function getCurrentLocation(): Promise<Coordinates> {
  return new Promise((resolve, reject) => {
    if (!navigator.geolocation) {
      reject(new Error('Geolocation is not supported by your browser'));
      return;
    }

    navigator.geolocation.getCurrentPosition(
      (position) => {
        resolve({
          latitude: position.coords.latitude,
          longitude: position.coords.longitude,
        });
      },
      (error) => {
        reject(error);
      },
      {
        enableHighAccuracy: true,
        timeout: 10000,
        maximumAge: 300000,
      }
    );
  });
}

export function formatDistance(distanceKm: number): string {
  if (distanceKm < 1) {
    return `${Math.round(distanceKm * 1000)} m`;
  }
  return `${distanceKm.toFixed(1)} km`;
}

export interface City {
  name: string;
  state: string;
  latitude: number;
  longitude: number;
}

export const CITIES: City[] = [
  { name: 'New York', state: 'NY', latitude: 40.7589, longitude: -73.9851 },
  { name: 'Los Angeles', state: 'CA', latitude: 34.0522, longitude: -118.2437 },
  { name: 'Chicago', state: 'IL', latitude: 41.8781, longitude: -87.6298 },
  { name: 'San Francisco', state: 'CA', latitude: 37.7749, longitude: -122.4194 },
  { name: 'Miami', state: 'FL', latitude: 25.7617, longitude: -80.1918 },
];

export const DEFAULT_LOCATION: Coordinates = CITIES[0];

export function getNearestCity(lat: number, lon: number): City {
  let nearestCity = CITIES[0];
  let minDistance = Infinity;

  CITIES.forEach((city) => {
    const distance = calculateDistance(lat, lon, city.latitude, city.longitude);
    if (distance < minDistance) {
      minDistance = distance;
      nearestCity = city;
    }
  });

  return nearestCity;
}

export function getCityByName(cityName: string): City | undefined {
  return CITIES.find((city) =>
    city.name.toLowerCase() === cityName.toLowerCase()
  );
}
