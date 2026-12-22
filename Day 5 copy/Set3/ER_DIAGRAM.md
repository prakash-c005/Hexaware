# Set 3: Hospital Records ER Diagram

## Diagram image

![Hospital Records ER diagram](er_diagram.png)

## Mermaid ER diagram

```mermaid
erDiagram
    DEPARTMENT ||--o{ DOCTOR : has
    PATIENT ||--o{ VISIT : makes
    DOCTOR ||--o{ VISIT : handles
    VISIT ||--o{ PRESCRIPTION : includes
    VISIT ||--o| BILLING : produces

    DEPARTMENT {
        int DeptID PK
        varchar DeptName UK
    }
    DOCTOR {
        int DoctorID PK
        varchar DoctorName
        int DeptID FK
    }
    PATIENT {
        int PatientID PK
        varchar PatientName
        varchar Address
    }
    VISIT {
        int VisitID PK
        int PatientID FK
        int DoctorID FK
        date VisitDate
        varchar Diagnosis
        varchar Status
    }
    PRESCRIPTION {
        int VisitID PK, FK
        int LineNum PK
        varchar Medicine
    }
    BILLING {
        int BillID PK
        int VisitID UK, FK
        decimal Amount
    }
```
