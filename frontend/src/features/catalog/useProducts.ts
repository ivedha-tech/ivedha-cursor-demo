import { useCallback, useEffect, useState } from 'react';
import { ApiError, listProducts } from '../../lib/api';
import type { Product } from '../../lib/types';

export function useProducts(initialQuery = '') {
  const [query, setQuery] = useState(initialQuery);
  const [products, setProducts] = useState<Product[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const load = useCallback(async (q: string) => {
    setLoading(true);
    setError(null);
    try {
      const data = await listProducts(q);
      setProducts(data.products);
    } catch (err) {
      const message =
        err instanceof ApiError ? err.message : 'Failed to load products';
      setError(message);
      setProducts([]);
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    const timer = setTimeout(() => {
      void load(query);
    }, 200);
    return () => clearTimeout(timer);
  }, [query, load]);

  return { query, setQuery, products, loading, error };
}
