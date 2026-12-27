# Set 2 — Complexity and Data-Structure Rationale

| Task / technique | Best time | Average time | Worst time | Auxiliary space | Reason |
|---|---:|---:|---:|---:|---|
| Binary search | O(1) | O(log n) | O(log n) | O(1) | Input IDs are sorted. |
| Linear search | O(1) | O(n) | O(n) | O(1) | Baseline that does not need sorted data. |
| Insertion sort | O(n) | O(n²) | O(n²) | O(1) | Good for small/nearly sorted statements; stable. |
| Merge sort | O(n log n) | O(n log n) | O(n log n) | O(n) | Stable and scalable. |
| Duplicate grouping with hash map | O(n) expected for grouping | O(n + comparisons within key groups) | O(n²) if one group is large | O(n) | Composite account/amount/merchant key narrows candidates; timestamps are checked within 60 seconds. |
| Queue operations | O(1) | O(1) | O(1) | O(n) total | FIFO for review backlog. |
| Stack push/pop | O(1) | O(1) | O(1) | O(n) total | LIFO for reversing latest adjustment. |
| Divide-and-conquer min/max | O(n) | O(n) | O(n) | O(log n) recursion for balanced splits | Combines minima/maxima from two halves. |
| Brute-force min/max scan | O(n) | O(n) | O(n) | O(1) | Simple baseline scan. |

## Stability
A stable sort preserves the relative input order of records with equal keys. For transactions sharing a posting timestamp, stability retains their original sequence, helping keep statements consistent and auditable.
