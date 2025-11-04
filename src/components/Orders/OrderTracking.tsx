import { useEffect, useState } from 'react';
import { supabase } from '../../lib/supabase';
import { useAuth } from '../../contexts/AuthContext';
import { Clock, CheckCircle, Package, Truck, Home } from 'lucide-react';

interface Order {
  id: string;
  restaurant_id: string;
  status: string;
  total_amount: number;
  delivery_fee: number;
  delivery_address: string;
  phone_number: string;
  special_instructions: string | null;
  payment_status: string;
  created_at: string;
  updated_at: string;
}

interface OrderTrackingProps {
  orderId: string;
  onBack: () => void;
}

const statusSteps = [
  { key: 'pending', label: 'Order Placed', icon: CheckCircle },
  { key: 'confirmed', label: 'Confirmed', icon: CheckCircle },
  { key: 'preparing', label: 'Preparing', icon: Package },
  { key: 'out_for_delivery', label: 'Out for Delivery', icon: Truck },
  { key: 'delivered', label: 'Delivered', icon: Home },
];

export function OrderTracking({ orderId, onBack }: OrderTrackingProps) {
  const { user } = useAuth();
  const [order, setOrder] = useState<Order | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (!user) return;

    fetchOrder();

    const subscription = supabase
      .channel('order-updates')
      .on(
        'postgres_changes',
        {
          event: 'UPDATE',
          schema: 'public',
          table: 'orders',
          filter: `id=eq.${orderId}`,
        },
        (payload) => {
          setOrder(payload.new as Order);
        }
      )
      .subscribe();

    return () => {
      subscription.unsubscribe();
    };
  }, [orderId, user]);

  const fetchOrder = async () => {
    try {
      const { data, error } = await supabase
        .from('orders')
        .select('*')
        .eq('id', orderId)
        .single();

      if (error) throw error;
      setOrder(data);
    } catch (error) {
      console.error('Error fetching order:', error);
    } finally {
      setLoading(false);
    }
  };

  if (loading) {
    return (
      <div className="flex items-center justify-center min-h-[400px]">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-orange-500"></div>
      </div>
    );
  }

  if (!order) {
    return (
      <div className="max-w-2xl mx-auto p-6 text-center">
        <p className="text-gray-600 mb-4">Order not found</p>
        <button onClick={onBack} className="text-orange-500 hover:text-orange-600 font-semibold">
          Go Back
        </button>
      </div>
    );
  }

  const currentStepIndex = statusSteps.findIndex((step) => step.key === order.status);
  const isCancelled = order.status === 'cancelled';

  return (
    <div className="max-w-2xl mx-auto p-6">
      <div className="bg-white rounded-xl shadow-md p-6 mb-6">
        <div className="flex items-center justify-between mb-6">
          <div>
            <h1 className="text-2xl font-bold text-gray-800">Order Tracking</h1>
            <p className="text-gray-600 text-sm">Order ID: {order.id.slice(0, 8)}</p>
          </div>
          {!isCancelled && (
            <div className="flex items-center gap-2 text-orange-500">
              <Clock className="w-5 h-5 animate-pulse" />
              <span className="font-semibold">Live Tracking</span>
            </div>
          )}
        </div>

        {isCancelled ? (
          <div className="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-lg text-center">
            <p className="font-semibold">Order Cancelled</p>
            <p className="text-sm mt-1">This order has been cancelled</p>
          </div>
        ) : (
          <div className="space-y-6">
            {statusSteps.map((step, index) => {
              const Icon = step.icon;
              const isCompleted = index <= currentStepIndex;
              const isCurrent = index === currentStepIndex;

              return (
                <div key={step.key} className="flex items-start gap-4">
                  <div className="relative">
                    <div
                      className={`w-12 h-12 rounded-full flex items-center justify-center transition-all ${
                        isCompleted
                          ? 'bg-orange-500 text-white'
                          : 'bg-gray-200 text-gray-400'
                      } ${isCurrent ? 'ring-4 ring-orange-200' : ''}`}
                    >
                      <Icon className="w-6 h-6" />
                    </div>
                    {index < statusSteps.length - 1 && (
                      <div
                        className={`absolute top-12 left-1/2 transform -translate-x-1/2 w-0.5 h-12 ${
                          isCompleted ? 'bg-orange-500' : 'bg-gray-200'
                        }`}
                      />
                    )}
                  </div>
                  <div className="flex-1 pt-2">
                    <p
                      className={`font-semibold ${
                        isCompleted ? 'text-gray-800' : 'text-gray-400'
                      }`}
                    >
                      {step.label}
                    </p>
                    {isCurrent && (
                      <p className="text-sm text-orange-500 mt-1">In Progress</p>
                    )}
                    {isCompleted && !isCurrent && (
                      <p className="text-sm text-green-600 mt-1">Completed</p>
                    )}
                  </div>
                </div>
              );
            })}
          </div>
        )}
      </div>

      <div className="bg-white rounded-xl shadow-md p-6 space-y-4">
        <h2 className="text-xl font-semibold text-gray-800">Order Details</h2>

        <div className="space-y-2 text-sm">
          <div className="flex justify-between">
            <span className="text-gray-600">Total Amount</span>
            <span className="font-semibold text-gray-800">
              ${order.total_amount.toFixed(2)}
            </span>
          </div>
          <div className="flex justify-between">
            <span className="text-gray-600">Payment Status</span>
            <span
              className={`font-semibold ${
                order.payment_status === 'completed' ? 'text-green-600' : 'text-yellow-600'
              }`}
            >
              {order.payment_status.charAt(0).toUpperCase() + order.payment_status.slice(1)}
            </span>
          </div>
        </div>

        <div className="border-t pt-4">
          <h3 className="font-semibold text-gray-800 mb-2">Delivery Address</h3>
          <p className="text-gray-600 text-sm">{order.delivery_address}</p>
        </div>

        <div>
          <h3 className="font-semibold text-gray-800 mb-2">Contact Number</h3>
          <p className="text-gray-600 text-sm">{order.phone_number}</p>
        </div>

        {order.special_instructions && (
          <div>
            <h3 className="font-semibold text-gray-800 mb-2">Special Instructions</h3>
            <p className="text-gray-600 text-sm">{order.special_instructions}</p>
          </div>
        )}

        <button
          onClick={onBack}
          className="w-full mt-4 bg-gray-100 text-gray-700 py-3 rounded-lg font-semibold hover:bg-gray-200 transition-colors"
        >
          Back to Home
        </button>
      </div>
    </div>
  );
}
