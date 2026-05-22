package handlers

import (
	"net/http"

	"github.com/shopflow/demo/internal/models"
	"github.com/shopflow/demo/internal/store"
)

type ProductsHandler struct {
	Store store.Store
}

func (h *ProductsHandler) List(w http.ResponseWriter, r *http.Request) {
	q := r.URL.Query().Get("q")
	products := h.Store.ListProducts(q)
	if products == nil {
		products = []models.Product{}
	}
	writeJSON(w, http.StatusOK, models.ProductListResponse{Products: products})
}
