package store

import "github.com/shopflow/demo/internal/models"

func SeedProducts() []models.Product {
	return []models.Product{
		{ID: "p1", Name: "Wireless Headphones", Price: 79.99, ImageURL: "https://placehold.co/400x300?text=Headphones", Category: "Electronics", Description: "Noise-cancelling over-ear headphones.", Stock: 25},
		{ID: "p2", Name: "Mechanical Keyboard", Price: 129.00, ImageURL: "https://placehold.co/400x300?text=Keyboard", Category: "Electronics", Description: "RGB mechanical keyboard with Cherry switches.", Stock: 15},
		{ID: "p3", Name: "Canvas Tote Bag", Price: 24.50, ImageURL: "https://placehold.co/400x300?text=Tote", Category: "Accessories", Description: "Durable cotton tote for everyday carry.", Stock: 40},
		{ID: "p4", Name: "Stainless Water Bottle", Price: 32.00, ImageURL: "https://placehold.co/400x300?text=Bottle", Category: "Accessories", Description: "Insulated 32oz bottle, keeps drinks cold 24h.", Stock: 30},
		{ID: "p5", Name: "Running Shoes", Price: 89.99, ImageURL: "https://placehold.co/400x300?text=Shoes", Category: "Footwear", Description: "Lightweight trainers for road and track.", Stock: 20},
		{ID: "p6", Name: "Organic Coffee Beans", Price: 18.75, ImageURL: "https://placehold.co/400x300?text=Coffee", Category: "Grocery", Description: "Single-origin medium roast, 12oz bag.", Stock: 50},
		{ID: "p7", Name: "Desk Lamp", Price: 45.00, ImageURL: "https://placehold.co/400x300?text=Lamp", Category: "Home", Description: "Adjustable LED desk lamp with dimmer.", Stock: 12},
		{ID: "p8", Name: "Yoga Mat", Price: 35.99, ImageURL: "https://placehold.co/400x300?text=Yoga", Category: "Fitness", Description: "Non-slip mat with carrying strap.", Stock: 18},
		{ID: "p9", Name: "Bluetooth Speaker", Price: 59.99, ImageURL: "https://placehold.co/400x300?text=Speaker", Category: "Electronics", Description: "Portable waterproof speaker, 12h battery.", Stock: 22},
		{ID: "p10", Name: "Notebook Set", Price: 14.99, ImageURL: "https://placehold.co/400x300?text=Notebook", Category: "Stationery", Description: "Pack of 3 ruled A5 notebooks.", Stock: 60},
	}
}
