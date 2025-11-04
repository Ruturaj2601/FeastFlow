import { Search, ShoppingBag, Truck } from 'lucide-react';

export function HowItWorks() {
  const steps = [
    {
      icon: Search,
      title: 'Choose Restaurant',
      description: 'Browse through hundreds of restaurants and choose your favorite cuisine',
      color: 'bg-rose-100 text-rose-600',
    },
    {
      icon: ShoppingBag,
      title: 'Choose & Order Food',
      description: 'Select your dishes, customize your order and add to cart',
      color: 'bg-orange-100 text-orange-600',
    },
    {
      icon: Truck,
      title: 'Delivery or Takeout',
      description: 'Get your food delivered to your doorstep or pick it up yourself',
      color: 'bg-green-100 text-green-600',
    },
  ];

  return (
    <div className="py-16 bg-gray-50">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="text-center mb-12">
          <h2 className="text-4xl font-bold text-gray-900 mb-4">How It Works</h2>
          <p className="text-lg text-gray-600 max-w-2xl mx-auto">
            Get your favourite food in 3 easy steps
          </p>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
          {steps.map((step, index) => {
            const Icon = step.icon;
            return (
              <div
                key={index}
                className="relative bg-white rounded-2xl p-8 shadow-md hover:shadow-xl transition-shadow"
              >
                <div className="absolute -top-4 left-8">
                  <div className={`w-16 h-16 rounded-full ${step.color} flex items-center justify-center shadow-lg`}>
                    <Icon className="w-8 h-8" />
                  </div>
                </div>

                <div className="mt-8">
                  <div className="flex items-center gap-3 mb-3">
                    <span className="text-3xl font-bold text-gray-300">0{index + 1}</span>
                    <h3 className="text-xl font-bold text-gray-900">{step.title}</h3>
                  </div>
                  <p className="text-gray-600 leading-relaxed">{step.description}</p>
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
}
