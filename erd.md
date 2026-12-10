# Entity Relationship Diagram

The diagram uses Mermaid ER notation. GitHub can render Mermaid diagrams in Markdown files.

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    CATEGORIES ||--o{ PRODUCTS : groups
    ORDERS ||--|{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : appears_in
    ORDERS ||--o{ PAYMENTS : has_attempts
    PRODUCTS ||--|| INVENTORY : has_stock

    CUSTOMERS {
        int customer_id PK
        varchar first_name
        varchar last_name
        varchar email UK
        varchar city
    }
    CATEGORIES {
        int category_id PK
        varchar category_name UK
    }
    PRODUCTS {
        int product_id PK
        varchar sku UK
        varchar product_name
        decimal price
        int category_id FK
    }
    ORDERS {
        int order_id PK
        int customer_id FK
        datetime order_date
        varchar order_status
        varchar shipping_city
    }
    ORDER_ITEMS {
        int order_item_id PK
        int order_id FK
        int product_id FK
        int quantity
        decimal unit_price
    }
    PAYMENTS {
        int payment_id PK
        int order_id FK
        decimal amount
        varchar payment_method
        varchar payment_status
    }
    INVENTORY {
        int product_id PK, FK
        int quantity_available
        int reorder_level
    }
```

## Relationship notes

- A customer can place multiple orders; each order belongs to one customer.
- A category can contain multiple products; each product belongs to one category.
- An order contains one or more order-item rows. The order-items table resolves the many-to-many relationship between orders and products.
- A product can appear in many order items, including items in different orders.
- An order can have multiple payment attempts. This supports failed and retried payments.
- Inventory uses `product_id` as both its primary key and a foreign key, giving each product one inventory row in this simplified model.
