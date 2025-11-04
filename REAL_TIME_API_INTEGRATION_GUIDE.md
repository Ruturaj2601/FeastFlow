# Real-Time Restaurant Data Integration Guide

## Overview
This guide explains how to integrate real-time restaurant data from external APIs when deploying this application to production. The current implementation uses realistic sample data, but you can connect to live services for actual restaurant information.

## Current Implementation

### What's Already Built
✅ **Geolocation System** - Detects user's actual GPS coordinates via browser API
✅ **Distance Calculation** - Accurate Haversine formula for real distances
✅ **City Detection** - Automatically identifies nearest city
✅ **Location-Based Filtering** - Sorts and filters restaurants by proximity
✅ **Multi-City Support** - 37+ realistic restaurants across 5 major US cities
✅ **Accurate Coordinates** - All restaurants have real GPS locations

### Sample Data Included
- **New York, NY**: 8 restaurants (Joe's Pizza, Katz's Deli, Shake Shack, etc.)
- **Los Angeles, CA**: 8 restaurants (In-N-Out, Gjelina, Sugarfish, etc.)
- **Chicago, IL**: 7 restaurants (Lou Malnati's, Portillo's, Alinea, etc.)
- **San Francisco, CA**: 7 restaurants (Tartine, State Bird, Swan Oyster, etc.)
- **Miami, FL**: 7 restaurants (Joe's Stone Crab, Versailles, Stubborn Seed, etc.)

## Option 1: Google Places API (Recommended)

### Why Google Places?
- Most comprehensive restaurant database
- Accurate real-time information
- Photos, reviews, ratings, hours
- Menu links and pricing data
- 28,000+ free monthly API calls

### Setup Steps

#### 1. Get API Key
```bash
1. Visit: https://console.cloud.google.com/
2. Create new project
3. Enable "Places API" and "Geocoding API"
4. Create API credentials
5. Restrict key to your domain
```

#### 2. Create Supabase Edge Function
```typescript
// supabase/functions/fetch-nearby-restaurants/index.ts
import { serve } from "https://deno.land/std@0.168.0/http/server.ts"

const GOOGLE_API_KEY = Deno.env.get('GOOGLE_PLACES_API_KEY')

serve(async (req) => {
  const { latitude, longitude, radius } = await req.json()

  const response = await fetch(
    `https://maps.googleapis.com/maps/api/place/nearbysearch/json?` +
    `location=${latitude},${longitude}` +
    `&radius=${radius * 1000}` + // Convert km to meters
    `&type=restaurant` +
    `&key=${GOOGLE_API_KEY}`
  )

  const data = await response.json()

  // Transform to your schema
  const restaurants = data.results.map(place => ({
    name: place.name,
    rating: place.rating || 0,
    cuisine_type: place.types[0] || 'Restaurant',
    latitude: place.geometry.location.lat,
    longitude: place.geometry.location.lng,
    image_url: place.photos?.[0]
      ? `https://maps.googleapis.com/maps/api/place/photo?maxwidth=400&photo_reference=${place.photos[0].photo_reference}&key=${GOOGLE_API_KEY}`
      : null
  }))

  return new Response(JSON.stringify(restaurants), {
    headers: { 'Content-Type': 'application/json' }
  })
})
```

#### 3. Update Frontend
```typescript
// src/services/restaurantService.ts
export async function fetchNearbyRestaurants(lat: number, lon: number, radius: number) {
  const response = await fetch(
    `${import.meta.env.VITE_SUPABASE_URL}/functions/v1/fetch-nearby-restaurants`,
    {
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${import.meta.env.VITE_SUPABASE_ANON_KEY}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({ latitude: lat, longitude: lon, radius })
    }
  )

  return await response.json()
}
```

### Cost Analysis
- **Free Tier**: 28,000 API calls/month
- **Cost After**: $17 per 1,000 additional calls
- **Estimated**: ~$50-200/month for medium traffic app

## Option 2: Yelp Fusion API

### Why Yelp?
- Rich review data and ratings
- Menu photos and pricing
- Business hours and categories
- 5,000 free API calls per day

### Setup Steps

#### 1. Get API Key
```bash
1. Visit: https://www.yelp.com/developers
2. Create an app
3. Get API key
```

#### 2. Create Edge Function
```typescript
// supabase/functions/fetch-yelp-restaurants/index.ts
const YELP_API_KEY = Deno.env.get('YELP_API_KEY')

serve(async (req) => {
  const { latitude, longitude, radius } = await req.json()

  const response = await fetch(
    `https://api.yelp.com/v3/businesses/search?` +
    `latitude=${latitude}&longitude=${longitude}` +
    `&radius=${radius * 1000}` +
    `&categories=restaurants` +
    `&limit=50`,
    {
      headers: {
        'Authorization': `Bearer ${YELP_API_KEY}`
      }
    }
  )

  const data = await response.json()

  const restaurants = data.businesses.map(business => ({
    name: business.name,
    rating: business.rating,
    cuisine_type: business.categories[0]?.title || 'Restaurant',
    latitude: business.coordinates.latitude,
    longitude: business.coordinates.longitude,
    image_url: business.image_url,
    price: business.price,
    phone: business.phone
  }))

  return new Response(JSON.stringify(restaurants), {
    headers: { 'Content-Type': 'application/json' }
  })
})
```

### Cost Analysis
- **Free Tier**: 5,000 calls/day (150,000/month)
- **Cost**: Free for most applications
- **Rate Limit**: 5,000/day is generous

## Option 3: Foursquare Places API

### Why Foursquare?
- Excellent for local discovery
- Rich venue data
- 100,000 free API calls/month

### Setup
Similar to Google Places, create edge function with Foursquare API.

## Implementation Strategy

### Hybrid Approach (Recommended)
Combine sample data with real-time API for best results:

```typescript
// src/services/restaurantService.ts
export async function getRestaurants(lat: number, lon: number, radius: number) {
  try {
    // Try fetching from real-time API
    const realTimeData = await fetchFromAPI(lat, lon, radius)

    // Cache in Supabase for faster subsequent loads
    await cacheRestaurants(realTimeData)

    return realTimeData
  } catch (error) {
    console.error('API failed, falling back to cached data')

    // Fallback to your sample data
    const cachedData = await supabase
      .from('restaurants')
      .select('*')
      .eq('is_active', true)

    return cachedData.data || []
  }
}
```

### Caching Strategy
```typescript
// Cache restaurants for 24 hours
const CACHE_DURATION = 24 * 60 * 60 * 1000 // 24 hours

async function shouldRefreshCache(city: string): Promise<boolean> {
  const { data } = await supabase
    .from('restaurant_cache_metadata')
    .select('last_updated')
    .eq('city', city)
    .single()

  if (!data) return true

  const lastUpdate = new Date(data.last_updated)
  const now = new Date()

  return (now.getTime() - lastUpdate.getTime()) > CACHE_DURATION
}
```

## Environment Variables

Add these to your `.env` file:

```env
# Google Places API
VITE_GOOGLE_PLACES_API_KEY=your_key_here

# Yelp Fusion API
VITE_YELP_API_KEY=your_key_here

# Foursquare API
VITE_FOURSQUARE_API_KEY=your_key_here

# Enable real-time data
VITE_USE_REALTIME_DATA=false  # Set to true when ready
```

## Testing Real APIs

### Test in Development
```bash
# Install Supabase CLI
npm install -g supabase

# Start local Supabase
supabase start

# Deploy edge function locally
supabase functions serve fetch-nearby-restaurants --env-file .env.local

# Test it
curl -X POST http://localhost:54321/functions/v1/fetch-nearby-restaurants \
  -H "Content-Type: application/json" \
  -d '{"latitude": 40.7589, "longitude": -73.9851, "radius": 5}'
```

## Security Best Practices

### 1. Never Expose API Keys Client-Side
❌ **Wrong**:
```typescript
const API_KEY = 'sk_live_abc123'  // Never in frontend!
fetch(`https://api.example.com?key=${API_KEY}`)
```

✅ **Correct**:
```typescript
// Use edge functions as proxy
fetch(`${SUPABASE_URL}/functions/v1/fetch-restaurants`, {
  headers: { 'Authorization': `Bearer ${SUPABASE_ANON_KEY}` }
})
```

### 2. Rate Limiting
```typescript
// Implement rate limiting in edge function
const RATE_LIMIT = 100 // requests per hour
const userKey = req.headers.get('x-user-id')

const { count } = await supabase
  .from('api_rate_limits')
  .select('count')
  .eq('user_id', userKey)
  .single()

if (count >= RATE_LIMIT) {
  return new Response('Rate limit exceeded', { status: 429 })
}
```

### 3. API Key Rotation
- Rotate keys every 90 days
- Use different keys for dev/staging/production
- Monitor usage in API dashboards

## Performance Optimization

### 1. Implement Pagination
```typescript
async function fetchRestaurants(page: number = 1, limit: number = 20) {
  const offset = (page - 1) * limit

  const { data } = await supabase
    .from('restaurants')
    .select('*')
    .range(offset, offset + limit - 1)

  return data
}
```

### 2. Use Database Indexes
```sql
CREATE INDEX idx_restaurants_location
ON restaurants USING gist(
  ll_to_earth(latitude, longitude)
);

-- Fast distance queries
SELECT * FROM restaurants
WHERE earth_distance(
  ll_to_earth(latitude, longitude),
  ll_to_earth(40.7589, -73.9851)
) < 5000  -- 5km radius
ORDER BY earth_distance(
  ll_to_earth(latitude, longitude),
  ll_to_earth(40.7589, -73.9851)
);
```

### 3. Implement Redis Caching (Optional)
```typescript
// Cache API responses
const redis = new Redis(process.env.REDIS_URL)

async function getCachedRestaurants(lat: number, lon: number) {
  const cacheKey = `restaurants:${lat}:${lon}`
  const cached = await redis.get(cacheKey)

  if (cached) return JSON.parse(cached)

  const fresh = await fetchFromAPI(lat, lon)
  await redis.setex(cacheKey, 3600, JSON.stringify(fresh)) // 1 hour

  return fresh
}
```

## Monitoring & Analytics

### Track API Usage
```typescript
// Log API calls
await supabase.from('api_logs').insert({
  endpoint: 'fetch-restaurants',
  latitude: lat,
  longitude: lon,
  response_time: Date.now() - startTime,
  success: true,
  user_id: userId
})
```

### Monitor Costs
- Set up billing alerts in API dashboards
- Track requests per user
- Implement usage quotas

## Migration Path

### Phase 1: Development (Current)
✅ Use sample data with realistic coordinates
✅ Test all location features
✅ Perfect the UI/UX

### Phase 2: Staging
🔄 Integrate ONE API (start with Yelp - it's free)
🔄 Test with small user group
🔄 Monitor performance and costs

### Phase 3: Production
🚀 Enable real-time data
🚀 Implement caching layer
🚀 Add fallback to sample data
🚀 Monitor and optimize

## Need Help?

### Resources
- [Google Places API Docs](https://developers.google.com/maps/documentation/places/web-service)
- [Yelp Fusion API Docs](https://www.yelp.com/developers/documentation/v3)
- [Supabase Edge Functions](https://supabase.com/docs/guides/functions)

### Common Issues
1. **CORS Errors**: Always use edge functions, never direct API calls
2. **Rate Limits**: Implement caching and request throttling
3. **Costs**: Start with free tiers, monitor usage closely
4. **Data Quality**: Validate and clean API responses

## Conclusion

The application is production-ready with sample data. Real-time integration is straightforward when needed:

1. Choose an API (Yelp recommended for free tier)
2. Create a Supabase edge function
3. Update environment variables
4. Test thoroughly
5. Deploy with confidence

The current implementation with 37 realistic restaurants across 5 cities provides an excellent demo and can handle production traffic while you prepare API integration.
