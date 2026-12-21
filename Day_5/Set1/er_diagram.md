# Set1 ER diagram

```mermaid
erDiagram
    Category ||--o{ Product : groups
    Supplier ||--o{ Product : supplies
    Product ||--o{ Stock : has
    Warehouse ||--o{ Stock : holds
    Category {
        int CategoryID PK
        string CategoryName UK
    }
    Supplier {
        int SupplierID PK
        string SupplierName UK
        string Phone
    }
    Warehouse {
        int WarehouseID PK
        string WarehouseName UK
    }
    Product {
        string SKU PK
        string ProductName
        int CategoryID FK
        int SupplierID FK
        int ReorderLevel
        bit Discontinued
    }
    Stock {
        string SKU PK, FK
        int WarehouseID PK, FK
        int Quantity
    }
```
