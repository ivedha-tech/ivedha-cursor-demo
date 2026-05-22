export type Product = {
  id: string;
  name: string;
  price: number;
  imageUrl: string;
  category: string;
  description: string;
  stock: number;
};

export type ProductListResponse = {
  products: Product[];
};
