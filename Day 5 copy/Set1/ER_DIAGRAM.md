# Set 1: Retail Inventory ER Diagram

## Diagram image

![Retail Inventory ER diagram](er_diagram.png)

## Mermaid ER diagram

```mermaid
erDiagram
    CATEGORY ||--o{ PRODUCT : contains
    SUPPLIER ||--o{ PRODUCT : supplies
    PRODUCT ||--o{ STOCK : has
    WAREHOUSE ||--o{ STOCK : stores

    CATEGORY {
        int CategoryID PK
        varchar CategoryName UK
    }
    SUPPLIER {
        int SupplierID PK
        varchar SupplierName UK
        varchar Phone
    }
    WAREHOUSE {
        int WarehouseID PK
        varchar WarehouseName UK
    }
    PRODUCT {
        varchar SKU PK
        varchar ProductName
        int CategoryID FK
        int SupplierID FK
        int ReorderLevel
        bit Discontinued
    }
    STOCK {
        varchar SKU PK, FK
        int WarehouseID PK, FK
        int Quantity
    }
```
