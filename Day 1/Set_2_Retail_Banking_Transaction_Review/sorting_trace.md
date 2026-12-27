# Set 2 — Insertion Sort trace (posting date ascending)

Input day numbers: `[4, 2, 3, 1]`

- Initial: `[4, 2, 3, 1]`
- Pass 1: insert 2 before 4 → `[2, 4, 3, 1]`
- Pass 2: insert 3 between 2 and 4 → `[2, 3, 4, 1]`
- Pass 3: insert 1 at the beginning → `[1, 2, 3, 4]`

Insertion sort is stable because it shifts only records with a strictly later date (`>`); equal timestamps keep their original relative order.
