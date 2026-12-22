# Set3 ER diagram

```mermaid
erDiagram
    Department ||--o{ Doctor : has
    Doctor ||--o{ Visit : attends
    Patient ||--o{ Visit : makes
    Visit ||--o{ Prescription : includes
    Visit ||--o| Billing : "billed as"
    Department {
        int DeptID PK
        string DeptName UK
    }
    Doctor {
        int DoctorID PK
        string DoctorName
        int DeptID FK
    }
    Patient {
        int PatientID PK
        string PatientName
        string Address
    }
    Visit {
        int VisitID PK
        int PatientID FK
        int DoctorID FK
        date VisitDate
        string Diagnosis
        string Status
    }
    Prescription {
        int VisitID PK, FK
        int LineNum PK
        string Medicine
    }
    Billing {
        int BillID PK
        int VisitID FK, UK
        decimal Amount
    }
```
