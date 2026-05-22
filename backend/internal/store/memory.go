package store

import (
	"strings"
	"sync"

	"github.com/shopflow/demo/internal/models"
)

type MemoryStore struct {
	mu       sync.RWMutex
	products []models.Product
}

func NewMemoryStore() *MemoryStore {
	return &MemoryStore{products: SeedProducts()}
}

func (s *MemoryStore) ListProducts(q string) []models.Product {
	s.mu.RLock()
	defer s.mu.RUnlock()

	q = strings.TrimSpace(q)
	if q == "" {
		out := make([]models.Product, len(s.products))
		copy(out, s.products)
		return out
	}

	needle := strings.ToLower(q)
	var out []models.Product
	for _, p := range s.products {
		if strings.Contains(strings.ToLower(p.Name), needle) {
			out = append(out, p)
		}
	}
	return out
}
