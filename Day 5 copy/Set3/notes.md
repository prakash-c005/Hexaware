# Set 3: Hospital Records

## Decomposition steps
1. 1NF: multiple prescriptions in one cell become rows in Prescription.
2. Patient: name and address depend on the patient, not the visit.
3. Doctor: doctor details depend on the doctor.
4. Department: visit -> doctor -> department is transitive (3NF), so Department is separate.
5. Visit: holds date, diagnosis and status, linking patient and doctor.
6. Billing: kept apart from clinical data, one bill per visit. Notes move to MongoDB.

## Three assumptions
1. Each doctor belongs to one department.
2. Each visit has one doctor and one main diagnosis.
3. Each visit produces at most one bill.
