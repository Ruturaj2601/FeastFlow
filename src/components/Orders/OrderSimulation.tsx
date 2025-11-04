import { useState, useEffect } from 'react';
import { CheckCircle, ChefHat, Truck, Star } from 'lucide-react';

interface OrderSimulationProps {
  orderId: string;
  restaurantName: string;
  onComplete: () => void;
}

type OrderStatus = 'confirmed' | 'preparing' | 'delivering' | 'delivered' | 'feedback';

export function OrderSimulation({ orderId, restaurantName, onComplete }: OrderSimulationProps) {
  const [status, setStatus] = useState<OrderStatus>('confirmed');
  const [rating, setRating] = useState(0);

  useEffect(() => {
    const timer1 = setTimeout(() => setStatus('preparing'), 1000);
    const timer2 = setTimeout(() => setStatus('delivering'), 6000);
    const timer3 = setTimeout(() => setStatus('delivered'), 11000);
    const timer4 = setTimeout(() => setStatus('feedback'), 13000);

    return () => {
      clearTimeout(timer1);
      clearTimeout(timer2);
      clearTimeout(timer3);
      clearTimeout(timer4);
    };
  }, []);

  const getIcon = () => {
    if (status === 'preparing') return <ChefHat className="w-16 h-16 text-orange-500 animate-bounce" />;
    if (status === 'delivering') return <Truck className="w-16 h-16 text-blue-500 animate-pulse" />;
    if (status === 'feedback') return <Star className="w-16 h-16 text-amber-500" />;
    return <CheckCircle className="w-16 h-16 text-green-500" />;
  };

  const getMessage = () => {
    if (status === 'confirmed') return 'Order Confirmed!';
    if (status === 'preparing') return 'Preparing Your Food';
    if (status === 'delivering') return 'On the Way!';
    if (status === 'delivered') return 'Order Delivered!';
    return 'How was your experience?';
  };

  return (
    <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4">
      <div className="bg-white rounded-2xl shadow-2xl max-w-lg w-full p-8">
        {status !== 'feedback' ? (
          <div className="text-center space-y-6">
            {getIcon()}
            <h2 className="text-2xl font-bold">{getMessage()}</h2>
            <p className="text-gray-600">Order #{orderId}</p>
          </div>
        ) : (
          <div className="space-y-6">
            <div className="text-center">
              <Star className="w-16 h-16 text-amber-500 mx-auto mb-4" />
              <h2 className="text-2xl font-bold mb-4">{getMessage()}</h2>
              <div className="flex justify-center gap-2">
                {[1, 2, 3, 4, 5].map((star) => (
                  <button
                    key={star}
                    onClick={() => setRating(star)}
                    className="transition-transform hover:scale-110"
                  >
                    <Star className={`w-10 h-10 ${star <= rating ? 'fill-amber-400 text-amber-400' : 'text-gray-300'}`} />
                  </button>
                ))}
              </div>
            </div>
            <div className="flex gap-3">
              <button
                onClick={onComplete}
                className="flex-1 px-6 py-3 border border-gray-300 rounded-lg"
              >
                Skip
              </button>
              <button
                onClick={onComplete}
                disabled={rating === 0}
                className="flex-1 bg-rose-500 text-white px-6 py-3 rounded-lg hover:bg-rose-600 disabled:opacity-50"
              >
                Submit
              </button>
            </div>
          </div>
        )}
      </div>
    </div>
  );
}
