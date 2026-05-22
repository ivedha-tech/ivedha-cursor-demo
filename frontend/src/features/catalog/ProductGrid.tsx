import type { Product } from '../../lib/types';
import { ProductCard } from './ProductCard';

type Props = {
  products: Product[];
};

export function ProductGrid({ products }: Props) {
  return (
    <div className="product-grid" data-testid="product-grid">
      {products.map((p) => (
        <ProductCard key={p.id} product={p} />
      ))}
    </div>
  );
}
