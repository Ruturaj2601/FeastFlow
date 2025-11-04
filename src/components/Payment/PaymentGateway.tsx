import { useState } from 'react';
import { CreditCard, CheckCircle } from 'lucide-react';

interface PaymentGatewayProps {
  amount: number;
  onSuccess: () => void;
  onCancel: () => void;
}

export function PaymentGateway({ amount, onSuccess, onCancel }: PaymentGatewayProps) {
  const [processing, setProcessing] = useState(false);

  const handlePayment = async (e: React.FormEvent) => {
    e.preventDefault();
    setProcessing(true);
    await new Promise(resolve => setTimeout(resolve, 2000));
    onSuccess();
  };

  return (
    <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4">
      <div className="bg-white rounded-2xl shadow-2xl max-w-lg w-full p-8">
        <div className="text-center mb-6">
          <CreditCard className="w-16 h-16 text-rose-500 mx-auto mb-4" />
          <h2 className="text-2xl font-bold mb-2">Complete Payment</h2>
          <p className="text-3xl font-bold text-rose-600">₹{amount.toFixed(2)}</p>
        </div>

        <form onSubmit={handlePayment} className="space-y-4">
          <div className="bg-amber-50 border border-amber-200 rounded-lg p-4 mb-6">
            <div className="flex gap-2">
              <CheckCircle className="w-5 h-5 text-amber-600" />
              <p className="text-sm text-amber-900">Demo Payment - No real payment</p>
            </div>
          </div>

          <div className="flex gap-3">
            <button
              type="button"
              onClick={onCancel}
              className="flex-1 px-6 py-3 border border-gray-300 rounded-lg hover:bg-gray-50"
            >
              Cancel
            </button>
            <button
              type="submit"
              disabled={processing}
              className="flex-1 bg-rose-500 text-white px-6 py-3 rounded-lg hover:bg-rose-600 disabled:opacity-50"
            >
              {processing ? 'Processing...' : 'Pay Now'}
            </button>
          </div>
        </form>
      </div>
    </div>
  );
}
