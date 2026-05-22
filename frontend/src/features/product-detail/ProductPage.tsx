import { useParams } from 'react-router-dom';

export function ProductPage() {
  const { id } = useParams<{ id: string }>();

  return (
    <section data-testid="product-page">
      <h1>Product</h1>
      <p className="placeholder">Product {id} — E2</p>
    </section>
  );
}
