import type { Category, Product, Item, Banner, User } from './types';

export const categories: Category[] = [
  { catid: '01', name: '网络文学', descn: '关于网络文学的书籍' },
  { catid: '02', name: '编程类', descn: '关于编程类的书籍' },
  { catid: '03', name: '文学类', descn: '关于文学类的书籍' },
  { catid: '04', name: '艺术类', descn: '关于艺术类的书籍' },
  { catid: '05', name: '农业技术类', descn: '关于农业技术类的书籍' },
  { catid: '06', name: '航空航天类', descn: '关于航空航天类的书籍' },
  { catid: '07', name: '电子图书类', descn: '关于电子图书类的书籍' },
  { catid: '08', name: '交通运输类', descn: '关于交通运输类的书籍' },
  { catid: '09', name: '工业技术类', descn: '关于工业技术类的书籍' },
  { catid: '10', name: '环境科学类', descn: '关于环境科学类的书籍' },
];

export const products: Product[] = [
  { productid: '1002', category: '02', name: 'Java Web开发', descn: '网络开发' },
  { productid: '1003', category: '03', name: '文学基础课程', descn: '精品图书' },
  { productid: '1004', category: '04', name: '艺术基础课程', descn: '精品图书' },
  { productid: '1005', category: '05', name: '由浅入深的了解农业技术', descn: '精品图书' },
  { productid: '1006', category: '06', name: '如何做一个优秀的宇航员', descn: '精品图书' },
  { productid: '1007', category: '01', name: '大主宰', descn: '精品图书' },
  { productid: '1008', category: '08', name: '驾考宝典', descn: '精品图书' },
  { productid: '1009', category: '09', name: '工业技术基础课程', descn: '精品图书' },
  { productid: '1010', category: '10', name: '环境保护', descn: '精品图书' },
  { productid: '1014', category: '02', name: 'Bootstrap前端开发', descn: '前端技术' },
  { productid: '1015', category: '02', name: 'Web应用技术指南', descn: '网络开发' },
  { productid: '1016', category: '02', name: 'jQuery程序设计基础教程', descn: '前端技术' },
  { productid: '1017', category: '02', name: 'Java程序设计基础教程', descn: 'Java技术' },
  { productid: '1018', category: '02', name: '基于HTML5的网页设计及应用', descn: '前端技术' },
  { productid: '1036', category: '01', name: '长生界', descn: '经典玄幻' },
  { productid: '1037', category: '01', name: '斗罗大陆', descn: '经典玄幻' },
  { productid: '1038', category: '01', name: '明朝那些事', descn: '历史普及' },
  { productid: '1039', category: '01', name: '倚天屠龙', descn: '武侠经典' },
];

export const items: Item[] = [
  { itemid: '1002', productid: '1002', listprice: 66.00, unitcost: 50.00, status: '1', attr1: '第1版', attr4: 'small01' },
  { itemid: '1003', productid: '1003', listprice: 58.00, unitcost: 36.00, status: '1', attr1: '第2版', attr4: 'small02' },
  { itemid: '1004', productid: '1004', listprice: 62.00, unitcost: 40.00, status: '1', attr1: '第2版', attr4: 'small03' },
  { itemid: '1005', productid: '1005', listprice: 38.00, unitcost: 28.00, status: '1', attr1: '第2版', attr4: 'small04' },
  { itemid: '1006', productid: '1006', listprice: 123.00, unitcost: 88.00, status: '1', attr1: '第2版', attr4: 'small05' },
  { itemid: '1007', productid: '1007', listprice: 48.00, unitcost: 35.00, status: '1', attr1: '第2版', attr4: 'small06' },
  { itemid: '1008', productid: '1008', listprice: 33.00, unitcost: 22.00, status: '1', attr1: '第2版', attr4: 'small07' },
  { itemid: '1009', productid: '1009', listprice: 160.00, unitcost: 130.00, status: '1', attr1: '第2版', attr4: 'small08' },
  { itemid: '1010', productid: '1010', listprice: 178.00, unitcost: 99.00, status: '1', attr1: '第2版', attr4: 'small09' },
  { itemid: '1014', productid: '1014', listprice: 55.00, unitcost: 40.00, status: '1', attr1: '第3版', attr4: 'small01' },
  { itemid: '1015', productid: '1015', listprice: 78.00, unitcost: 55.00, status: '1', attr1: '第1版', attr4: 'small02' },
  { itemid: '1016', productid: '1016', listprice: 45.00, unitcost: 30.00, status: '1', attr1: '第2版', attr4: 'small03' },
  { itemid: '1017', productid: '1017', listprice: 68.00, unitcost: 48.00, status: '1', attr1: '第4版', attr4: 'small04' },
  { itemid: '1018', productid: '1018', listprice: 52.00, unitcost: 38.00, status: '1', attr1: '第2版', attr4: 'small05' },
  { itemid: '1036', productid: '1036', listprice: 39.00, unitcost: 25.00, status: '1', attr1: '完整版', attr4: 'small06' },
  { itemid: '1037', productid: '1037', listprice: 45.00, unitcost: 30.00, status: '1', attr1: '全套', attr4: 'small07' },
  { itemid: '1038', productid: '1038', listprice: 58.00, unitcost: 42.00, status: '1', attr1: '新版', attr4: 'small08' },
  { itemid: '1039', productid: '1039', listprice: 42.00, unitcost: 28.00, status: '1', attr1: '珍藏本', attr4: 'small09' },
];

export const banners: Banner[] = [
  { id: 1, image: 'https://neeko-copilot.bytedance.net/api/text_to_image?prompt=bookstore%20banner%20with%20books%20and%20reading%20theme%20warm%20colors&image_size=landscape_16_9', title: '新书上架', description: '海量新书等你来选' },
  { id: 2, image: 'https://neeko-copilot.bytedance.net/api/text_to_image?prompt=promotion%20sale%20banner%20for%20bookstore%20discount%20offer&image_size=landscape_16_9', title: '限时特惠', description: '全场图书8折起' },
  { id: 3, image: 'https://neeko-copilot.bytedance.net/api/text_to_image?prompt=reading%20culture%20bookstore%20elegant%20library%20atmosphere&image_size=landscape_16_9', title: '阅读文化', description: '品味书香人生' },
];

export const mockUsers: User[] = [
  { userid: '1', username: 'bookstore', password: 'm123', email: '823160453@qq.com', firstname: 'Duo', lastname: 'shilin' },
  { userid: '2', username: 'zhang', password: 'm123', email: 'zhang@live.cn', firstname: '张', lastname: '小萱' },
  { userid: '3', username: 'lisi', password: 'm123', email: 'lisi@test.com', firstname: '李', lastname: '四' },
];

export const getBookById = (itemid: string) => {
  const item = items.find(i => i.itemid === itemid);
  if (!item) return null;
  const product = products.find(p => p.productid === item.productid);
  const category = categories.find(c => c.catid === product?.category);
  return {
    ...item,
    productName: product?.name || '',
    productDescn: product?.descn || '',
    categoryName: category?.name || '',
    image: `https://neeko-copilot.bytedance.net/api/text_to_image?prompt=book%20cover%20${encodeURIComponent(product?.name || 'book')}&image_size=portrait_4_3`,
  };
};

export const getBooksByCategory = (catid: string) => {
  const categoryProducts = products.filter(p => p.category === catid);
  return categoryProducts.map(product => {
    const item = items.find(i => i.productid === product.productid);
    return {
      ...item,
      productName: product.name,
      productDescn: product.descn,
      image: `https://neeko-copilot.bytedance.net/api/text_to_image?prompt=book%20cover%20${encodeURIComponent(product.name)}&image_size=portrait_4_3`,
    };
  }).filter(Boolean);
};

export const searchBooks = (keyword: string) => {
  const lowerKeyword = keyword.toLowerCase();
  return products.filter(p => 
    p.name.toLowerCase().includes(lowerKeyword) || 
    p.descn.toLowerCase().includes(lowerKeyword)
  ).map(product => {
    const item = items.find(i => i.productid === product.productid);
    return {
      ...item,
      productName: product.name,
      productDescn: product.descn,
      image: `https://neeko-copilot.bytedance.net/api/text_to_image?prompt=book%20cover%20${encodeURIComponent(product.name)}&image_size=portrait_4_3`,
    };
  }).filter(Boolean);
};

export const getAllBooks = () => {
  return products.map(product => {
    const item = items.find(i => i.productid === product.productid);
    const category = categories.find(c => c.catid === product.category);
    return {
      ...item,
      productName: product.name,
      productDescn: product.descn,
      categoryName: category?.name || '',
      image: `https://neeko-copilot.bytedance.net/api/text_to_image?prompt=book%20cover%20${encodeURIComponent(product.name)}&image_size=portrait_4_3`,
    };
  }).filter(Boolean);
};