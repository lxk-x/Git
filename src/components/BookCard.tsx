import { Link } from 'react-router-dom';
import { ShoppingCart, Star } from 'lucide-react';
import { useStore } from '../store/useStore';

interface BookCardProps {
  itemid: string;
  productName: string;
  productDescn: string;
  listprice: number;
  image: string;
  attr1?: string;
}

export default function BookCard({ itemid, productName, productDescn, listprice, image, attr1 }: BookCardProps) {
  const { addToCart, currentUser } = useStore();

  const handleAddToCart = (e: React.MouseEvent) => {
    e.preventDefault();
    if (!currentUser) {
      alert('请先登录');
      return;
    }
    addToCart({
      itemid,
      productid: itemid,
      name: productName,
      price: listprice,
      quantity: 1,
      image,
    });
    alert('已添加到购物车');
  };

  return (
    <div className="bg-white rounded-xl shadow-md overflow-hidden hover:shadow-xl transition-shadow duration-300">
      <div className="relative h-48 overflow-hidden">
        <img
          src={image}
          alt={productName}
          className="w-full h-full object-cover hover:scale-110 transition-transform duration-300"
        />
        {attr1 && (
          <span className="absolute top-2 right-2 bg-blue-600 text-white text-xs px-2 py-1 rounded">
            {attr1}
          </span>
        )}
      </div>
      <div className="p-4">
        <div className="flex items-center space-x-1 mb-2">
          <Star className="w-4 h-4 text-yellow-500 fill-yellow-500" />
          <span className="text-sm text-gray-500">4.5</span>
        </div>
        <h3 className="font-semibold text-gray-800 mb-2 truncate">{productName}</h3>
        <p className="text-sm text-gray-500 mb-3">{productDescn}</p>
        <div className="flex items-center justify-between">
          <span className="text-lg font-bold text-red-500">¥{listprice.toFixed(2)}</span>
          <div className="flex space-x-2">
            <Link
              to={`/book/${itemid}`}
              className="px-3 py-1.5 bg-blue-100 text-blue-600 rounded-lg text-sm hover:bg-blue-200 transition-colors"
            >
              详情
            </Link>
            <button
              onClick={handleAddToCart}
              className="px-3 py-1.5 bg-red-500 text-white rounded-lg text-sm hover:bg-red-600 transition-colors"
            >
              <ShoppingCart className="w-4 h-4 inline-block mr-1" />
              加入
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}