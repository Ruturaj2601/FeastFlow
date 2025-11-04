import { createClient } from '@supabase/supabase-js';

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

if (!supabaseUrl || !supabaseAnonKey) {
  throw new Error('Missing Supabase environment variables');
}

export const supabase = createClient(supabaseUrl, supabaseAnonKey);

export type Database = {
  public: {
    Tables: {
      user_profiles: {
        Row: {
          id: string;
          full_name: string;
          email: string;
          phone_number: string | null;
          default_address: string | null;
          created_at: string;
          updated_at: string;
        };
        Insert: {
          id: string;
          full_name: string;
          email: string;
          phone_number?: string | null;
          default_address?: string | null;
          created_at?: string;
          updated_at?: string;
        };
        Update: {
          id?: string;
          full_name?: string;
          email?: string;
          phone_number?: string | null;
          default_address?: string | null;
          created_at?: string;
          updated_at?: string;
        };
      };
      restaurants: {
        Row: {
          id: string;
          name: string;
          description: string;
          image_url: string | null;
          cuisine_type: string;
          rating: number;
          delivery_time: number;
          minimum_order: number;
          delivery_fee: number;
          is_active: boolean;
          created_at: string;
        };
      };
      menu_items: {
        Row: {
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
          created_at: string;
        };
      };
      orders: {
        Row: {
          id: string;
          user_id: string;
          restaurant_id: string;
          status: string;
          total_amount: number;
          delivery_fee: number;
          delivery_address: string;
          phone_number: string;
          special_instructions: string | null;
          payment_status: string;
          payment_intent_id: string | null;
          created_at: string;
          updated_at: string;
        };
        Insert: {
          id?: string;
          user_id: string;
          restaurant_id: string;
          status?: string;
          total_amount: number;
          delivery_fee?: number;
          delivery_address: string;
          phone_number: string;
          special_instructions?: string | null;
          payment_status?: string;
          payment_intent_id?: string | null;
          created_at?: string;
          updated_at?: string;
        };
        Update: {
          status?: string;
          payment_status?: string;
          payment_intent_id?: string | null;
          updated_at?: string;
        };
      };
      order_items: {
        Row: {
          id: string;
          order_id: string;
          menu_item_id: string;
          quantity: number;
          price: number;
          special_requests: string | null;
        };
        Insert: {
          id?: string;
          order_id: string;
          menu_item_id: string;
          quantity: number;
          price: number;
          special_requests?: string | null;
        };
      };
      reviews: {
        Row: {
          id: string;
          user_id: string;
          restaurant_id: string;
          order_id: string;
          rating: number;
          comment: string | null;
          created_at: string;
        };
        Insert: {
          id?: string;
          user_id: string;
          restaurant_id: string;
          order_id: string;
          rating: number;
          comment?: string | null;
          created_at?: string;
        };
        Update: {
          rating?: number;
          comment?: string | null;
        };
      };
      user_preferences: {
        Row: {
          id: string;
          user_id: string;
          favorite_cuisines: string[];
          dietary_restrictions: string[];
          preferred_spice_level: number;
          created_at: string;
          updated_at: string;
        };
        Insert: {
          id?: string;
          user_id: string;
          favorite_cuisines?: string[];
          dietary_restrictions?: string[];
          preferred_spice_level?: number;
          created_at?: string;
          updated_at?: string;
        };
        Update: {
          favorite_cuisines?: string[];
          dietary_restrictions?: string[];
          preferred_spice_level?: number;
          updated_at?: string;
        };
      };
    };
  };
};
