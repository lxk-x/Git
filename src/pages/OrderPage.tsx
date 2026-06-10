import { useNavigate } from 'react-router-dom';
import { Package, Clock, CheckCircle } from 'lucide-react';
import Navbar from '../components/Navbar';
import { useStore } from '../store/useStore';

export default function OrderPage() {
  const navigate = useNavigate();
  const { orders, currentUser } = useStore();

  if (!currentUser) {
    return (
      <div className="min-h-screen bg-gray-50">
        <Navbar />
        <main className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
          <div className="bg-white rounded-xl shadow-md p-12 text-center">
            <Package className="w-16 h-16 text-gray-300 mx-auto mb-4" />
            <p className="text-gray-500 mb-4">请先登录查看订单</p>
            <button
              onClick={() => navigate('/login')}
              className="px-6 py-3 bg-blue-600 hover:bg-blue-700 text-white rounded-xl transition-colors"
            >
              去登录
            </button>
          </div>
        </main>
      </div>
    );
  }

  const userOrders = orders.filter(order => order.userid === currentUser.userid);

  return (
    <div className="min-h-screen bg-gray-50">
      <Navbar />
      <main className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <h1 className="text-2xl font-bold text-gray-800 mb-6">我的订单</h1>

        {userOrders.length > 0 ? (
          <div className="space-y-6">
            {userOrders.map((order) => (
              <div key={order.orderid} className="bg-white rounded-xl shadow-md overflow-hidden">
                <div className="bg-gray-50 px-6 py-4">
                  <div className="flex items-center justify-between">
                    <div className="flex items-center space-x-4">
                      <span className="font-bold text-gray-800">订单号: {order.orderid}</span>
                      <span className="flex items-center text-gray-500 text-sm">
                        <Clock className="w-4 h-4 mr-1" />
                        {order.orderdate}
                      </span>
                    </div>
                    <span className="flex items-center text-green-600">
                      <CheckCircle className="w-5 h-5 mr-1" />
                      已完成
                    </span>
                  </div>
                </div>
                <div className="p-6">
                  <div className="space-y-3">
                    {order.items.map((item, index) => (
                      <div
                        key={`${order.orderid}-${index}`}
                        className="flex items-center"
                      >
                        <img
                          src={item.image}
                          alt={item.name}
                          className="w-16 h-16 object-cover rounded-lg"
                        />
                        <div className="flex-1 ml-4">
                          <h4 className="font-semibold text-gray-800">{item.name}</h4>
                          <p className="text-gray-500 text-sm">数量: {item.quantity}</p>
                        </div>
                        <span className="font-bold text-gray-800">
                          ¥{(item.price * item.quantity).toFixed(2)}
                        </span>
                      </div>
                    ))}
                  </div>
                  <div className="border-t border-gray-100 mt-4 pt-4 flex justify-end">
                    <span className="text-lg font-bold text-red-500">
                      总计: ¥{order.totalprice.toFixed(2)}
                    </span>
                  </div>
                </div>
              </div>
            ))}
          </div>
        ) : (
          <div className="bg-white rounded-xl shadow-md p-12 text-center">
            <Package className="w-16 h-16 text-gray-300 mx-auto mb-4" />
            <p className="text-gray-500 mb-4">暂无订单</p>
            <button
              onClick={() => navigate('/books')}
              className="px-6 py-3 bg-blue-600 hover:bg-blue-700 text-white rounded-xl transition-colors"
            >
              去购物
            </button>
          </div>
        )}
      </main>
    </div>
  );
}