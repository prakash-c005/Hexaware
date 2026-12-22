# Set2 ER diagram

```mermaid
erDiagram
    Branch ||--o{ Manager : employs
    Manager ||--o{ Account : manages
    Customer ||--o{ AccountHolder : holds
    Account ||--o{ AccountHolder : "held by"
    Account ||--o{ Txn : records
    Branch {
        int BranchID PK
        string BranchName UK
    }
    Manager {
        int ManagerID PK
        string ManagerName
        int BranchID FK
    }
    Customer {
        int CustomerID PK
        string CustomerName
        string Address
    }
    Account {
        int AccountID PK
        string AccountNo UK
        string AccountType
        int ManagerID FK
        decimal Balance
        date OpenedDate
    }
    AccountHolder {
        int CustomerID PK, FK
        int AccountID PK, FK
    }
    Txn {
        int TxnID PK
        int AccountID FK
        datetime TxnDate
        string Description
    }
```
