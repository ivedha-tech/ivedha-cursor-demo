package handlers

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"testing"

	"github.com/shopflow/demo/internal/models"
	"github.com/shopflow/demo/internal/store"
)

func TestProductsHandler_List(t *testing.T) {
	s := store.NewMemoryStore()
	h := &ProductsHandler{Store: s}

	tests := []struct {
		name      string
		query     string
		wantCount int
		wantNames []string
	}{
		{
			name:      "all products",
			query:     "",
			wantCount: 10,
		},
		{
			name:      "search headphones case insensitive",
			query:     "q=headphones",
			wantCount: 1,
			wantNames: []string{"Wireless Headphones"},
		},
		{
			name:      "search partial match",
			query:     "q=desk",
			wantCount: 1,
			wantNames: []string{"Desk Lamp"},
		},
		{
			name:      "search no matches",
			query:     "q=zzznomatch",
			wantCount: 0,
		},
		{
			name:      "search electronics",
			query:     "q=bluetooth",
			wantCount: 1,
			wantNames: []string{"Bluetooth Speaker"},
		},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			url := "/api/v1/products"
			if tt.query != "" {
				url += "?" + tt.query
			}
			req := httptest.NewRequest(http.MethodGet, url, nil)
			rec := httptest.NewRecorder()
			h.List(rec, req)

			if rec.Code != http.StatusOK {
				t.Fatalf("status = %d, want 200", rec.Code)
			}

			var body models.ProductListResponse
			if err := json.NewDecoder(rec.Body).Decode(&body); err != nil {
				t.Fatalf("decode: %v", err)
			}
			if len(body.Products) != tt.wantCount {
				t.Fatalf("len(products) = %d, want %d", len(body.Products), tt.wantCount)
			}
			for i, want := range tt.wantNames {
				if body.Products[i].Name != want {
					t.Fatalf("products[%d].Name = %q, want %q", i, body.Products[i].Name, want)
				}
			}
		})
	}
}
