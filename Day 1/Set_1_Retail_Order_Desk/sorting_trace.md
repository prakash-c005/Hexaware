# Set 1 — Bubble Sort trace (descending amount)

Input: `[120, 450, 200, 700, 300]`

**Pass 1**
- Compare 120 and 450: swap → `[450, 120, 200, 700, 300]`
- Compare 120 and 200: swap → `[450, 200, 120, 700, 300]`
- Compare 120 and 700: swap → `[450, 200, 700, 120, 300]`
- Compare 120 and 300: swap → `[450, 200, 700, 300, 120]`

**Pass 2**
- 450 and 200: no swap.
- 200 and 700: swap → `[450, 700, 200, 300, 120]`
- 200 and 300: swap → `[450, 700, 300, 200, 120]`

**Pass 3**
- 450 and 700: swap → `[700, 450, 300, 200, 120]`
- 450 and 300: no swap.

Final order: `[700, 450, 300, 200, 120]`.
