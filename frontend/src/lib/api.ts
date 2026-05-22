import type { ProductListResponse } from './types';

const API_BASE = import.meta.env.VITE_API_URL ?? 'http://localhost:8080';

export type ApiErrorBody = {
  error: {
    code: string;
    message: string;
  };
};

export class ApiError extends Error {
  constructor(
    public readonly code: string,
    message: string,
    public readonly status: number,
  ) {
    super(message);
    this.name = 'ApiError';
  }
}

export async function apiFetch<T>(
  path: string,
  init?: RequestInit,
): Promise<T> {
  const url = path.startsWith('http') ? path : `${API_BASE}${path}`;
  const res = await fetch(url, {
    ...init,
    headers: {
      'Content-Type': 'application/json',
      ...init?.headers,
    },
  });

  if (!res.ok) {
    let body: ApiErrorBody | undefined;
    try {
      body = (await res.json()) as ApiErrorBody;
    } catch {
      /* non-JSON error */
    }
    throw new ApiError(
      body?.error?.code ?? 'request_failed',
      body?.error?.message ?? res.statusText,
      res.status,
    );
  }

  if (res.status === 204) {
    return undefined as T;
  }

  return res.json() as Promise<T>;
}

export async function healthCheck(): Promise<{ status: string }> {
  return apiFetch('/health');
}

export async function listProducts(q?: string): Promise<ProductListResponse> {
  const params = q?.trim() ? `?q=${encodeURIComponent(q.trim())}` : '';
  return apiFetch(`/api/v1/products${params}`);
}
