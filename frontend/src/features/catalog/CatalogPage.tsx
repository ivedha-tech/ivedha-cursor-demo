import { ProductGrid } from './ProductGrid';
import { SearchInput } from './SearchInput';
import { useProducts } from './useProducts';

export function CatalogPage() {
  const { query, setQuery, products, loading, error } = useProducts();

  return (
    <section data-testid="home-page">
      <header className="catalog-header">
        <h1>Catalog</h1>
        <SearchInput value={query} onChange={setQuery} />
      </header>

      {loading && <p className="status-message">Loading products…</p>}
      {error && (
        <p className="status-message status-message--error" role="alert">
          {error}
        </p>
      )}
      {!loading && !error && products.length === 0 && (
        <p className="empty-state" data-testid="catalog-empty">
          No products match your search.
        </p>
      )}
      {!loading && !error && products.length > 0 && (
        <ProductGrid products={products} />
      )}
    </section>
  );
}
