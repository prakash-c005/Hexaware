# Set 2: Bank Accounts ER Diagram

## Diagram image

![Bank Accounts ER diagram](er_diagram.png)

## Mermaid ER diagram

```mermaid
erDiagram
    BRANCH ||--o{ MANAGER : employs
    MANAGER ||--o{ ACCOUNT : manages
    CUSTOMER ||--o{ ACCOUNT_HOLDER : owns
    ACCOUNT ||--o{ ACCOUNT_HOLDER : has
    ACCOUNT ||--o{ TXN : records

    BRANCH {
        int BranchID PK
        varchar BranchName UK
    }
    MANAGER {
        int ManagerID PK
        varchar ManagerName
        int BranchID FK
    }
    CUSTOMER {
        int CustomerID PK
        varchar CustomerName
        varchar Address
    }
    ACCOUNT {
        int AccountID PK
        char AccountNo UK
        varchar AccountType
        int ManagerID FK
        decimal Balance
        date OpenedDate
    }
    ACCOUNT_HOLDER {
        int CustomerID PK, FK
        int AccountID PK, FK
    }
    TXN {
        int TxnID PK
        int AccountID FK
        datetime2 TxnDate
        varchar Description
    }
```
