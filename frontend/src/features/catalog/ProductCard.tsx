import { Link } from 'react-router-dom';
import type { Product } from '../../lib/types';

type Props = {
  product: Product;
};

export function ProductCard({ product }: Props) {
  return (
    <article className="product-card" data-testid="product-card">
      <Link to={`/products/${product.id}`}>
        <img src={product.imageUrl} alt={product.name} loading="lazy" />
        <h2>{product.name}</h2>
        <p className="product-card__category">{product.category}</p>
        <p className="product-card__price">${product.price.toFixed(2)}</p>
      </Link>
    </article>
  );
}
