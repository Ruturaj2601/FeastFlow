import { MapPin, Phone, Mail, Facebook, Twitter, Instagram, Youtube } from 'lucide-react';

export function Footer() {
  return (
    <footer className="bg-gray-900 text-gray-300">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-8 mb-8">
          <div>
            <h3 className="text-2xl font-bold text-white mb-4 bg-gradient-to-r from-rose-500 to-red-600 bg-clip-text text-transparent">
              FeastFlow
            </h3>
            <p className="mb-4 text-sm leading-relaxed">
              Your favorite food delivered hot & fresh to your doorstep. Order from the best restaurants in Maharashtra.
            </p>
            <div className="flex gap-3">
              <a href="#" className="w-10 h-10 bg-gray-800 rounded-full flex items-center justify-center hover:bg-rose-500 transition-colors">
                <Facebook className="w-5 h-5" />
              </a>
              <a href="#" className="w-10 h-10 bg-gray-800 rounded-full flex items-center justify-center hover:bg-rose-500 transition-colors">
                <Twitter className="w-5 h-5" />
              </a>
              <a href="#" className="w-10 h-10 bg-gray-800 rounded-full flex items-center justify-center hover:bg-rose-500 transition-colors">
                <Instagram className="w-5 h-5" />
              </a>
              <a href="#" className="w-10 h-10 bg-gray-800 rounded-full flex items-center justify-center hover:bg-rose-500 transition-colors">
                <Youtube className="w-5 h-5" />
              </a>
            </div>
          </div>

          <div>
            <h4 className="text-white font-semibold mb-4">About</h4>
            <ul className="space-y-2 text-sm">
              <li><a href="#" className="hover:text-rose-500 transition-colors">About Us</a></li>
              <li><a href="#" className="hover:text-rose-500 transition-colors">Team</a></li>
              <li><a href="#" className="hover:text-rose-500 transition-colors">Careers</a></li>
              <li><a href="#" className="hover:text-rose-500 transition-colors">Blog</a></li>
              <li><a href="#" className="hover:text-rose-500 transition-colors">Press</a></li>
            </ul>
          </div>

          <div>
            <h4 className="text-white font-semibold mb-4">For Restaurants</h4>
            <ul className="space-y-2 text-sm">
              <li><a href="#" className="hover:text-rose-500 transition-colors">Partner With Us</a></li>
              <li><a href="#" className="hover:text-rose-500 transition-colors">Restaurant Dashboard</a></li>
              <li><a href="#" className="hover:text-rose-500 transition-colors">Privacy Policy</a></li>
              <li><a href="#" className="hover:text-rose-500 transition-colors">Terms & Conditions</a></li>
              <li><a href="#" className="hover:text-rose-500 transition-colors">Help & Support</a></li>
            </ul>
          </div>

          <div>
            <h4 className="text-white font-semibold mb-4">Contact Us</h4>
            <ul className="space-y-3 text-sm">
              <li className="flex items-start gap-3">
                <MapPin className="w-5 h-5 text-rose-500 flex-shrink-0 mt-0.5" />
                <span>123 Food Street, Mumbai, Maharashtra 400001</span>
              </li>
              <li className="flex items-center gap-3">
                <Phone className="w-5 h-5 text-rose-500 flex-shrink-0" />
                <span>+91 22 1234 5678</span>
              </li>
              <li className="flex items-center gap-3">
                <Mail className="w-5 h-5 text-rose-500 flex-shrink-0" />
                <span>support@fooddelivery.com</span>
              </li>
            </ul>

            <div className="mt-6">
              <h5 className="text-white font-semibold mb-3">We Accept</h5>
              <div className="flex flex-wrap gap-2">
                <div className="bg-white px-3 py-1.5 rounded text-xs font-semibold text-gray-900">VISA</div>
                <div className="bg-white px-3 py-1.5 rounded text-xs font-semibold text-gray-900">Mastercard</div>
                <div className="bg-white px-3 py-1.5 rounded text-xs font-semibold text-gray-900">UPI</div>
                <div className="bg-white px-3 py-1.5 rounded text-xs font-semibold text-gray-900">Paytm</div>
              </div>
            </div>
          </div>
        </div>

        <div className="border-t border-gray-800 pt-8">
          <div className="flex flex-col md:flex-row justify-between items-center gap-4">
            <p className="text-sm">
              © 2024 Food Delivery. All rights reserved.
            </p>
            <div className="flex gap-6 text-sm">
              <a href="#" className="hover:text-rose-500 transition-colors">Privacy Policy</a>
              <a href="#" className="hover:text-rose-500 transition-colors">Terms of Service</a>
              <a href="#" className="hover:text-rose-500 transition-colors">Cookie Policy</a>
            </div>
          </div>
        </div>
      </div>
    </footer>
  );
}
