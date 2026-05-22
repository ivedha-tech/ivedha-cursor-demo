package store

import "github.com/shopflow/demo/internal/models"

type Store interface {
	ListProducts(q string) []models.Product
}
