# Set 3 — Selection Sort trace (urgency ascending, then arrival)

Example keys `(urgency, arrival)`: `[(3,09:20), (1,09:30), (2,09:10), (1,09:05)]`

- Initial: `[(3,09:20), (1,09:30), (2,09:10), (1,09:05)]`
- Pass 1: minimum is `(1,09:05)`; swap with first → `[(1,09:05), (1,09:30), (2,09:10), (3,09:20)]`
- Pass 2: minimum remaining is `(1,09:30)`; no swap.
- Pass 3: minimum remaining is `(2,09:10)`; no swap.

Final order: `[(1,09:05), (1,09:30), (2,09:10), (3,09:20)]`.
