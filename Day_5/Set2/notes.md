# Set 2: Bank Accounts

## Assumptions
Joint accounts are allowed, each manager works at one branch, and an opened date was added (the sheet lacks it, but task 4 needs it).

## Normalisation and keys
- 1NF: the free-text "last transaction" becomes rows in Txn.
- 2NF: customer details depend only on the customer and account details only on the account.
- 3NF/BCNF: manager -> branch is transitive, so Account stores ManagerID only. Every determinant is a key.
- Candidate keys: Account has AccountID and AccountNo. Composite key: AccountHolder (CustomerID, AccountID).

## Cascade rules
- Account -> AccountHolder: CASCADE, because a holder link means nothing without the account.
- Customer, Manager, Branch and Txn: NO ACTION, to protect accounts and audit history.

## DELETE, TRUNCATE, DROP
| Command | Removes | Identity | Rollback inside a transaction |
|---|---|---|---|
| DELETE | chosen or all rows | continues (4) | yes |
| TRUNCATE | all rows | resets to seed (1) | yes |
| DROP | table and data | gone with table | yes |

## Why MongoDB for activity logs
Logs are high-volume, append-only and vary by event. A capped collection keeps insertion order and discards the oldest entries automatically. SQL Server would need schema changes and a purge job. Do not use a capped collection as the only copy of audit records.
