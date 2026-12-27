# Set 3 — Complexity and Data-Structure Rationale

| Task / technique | Best time | Average time | Worst time | Auxiliary space | Reason |
|---|---:|---:|---:|---:|---|
| Linear search | O(1) | O(n) | O(n) | O(1) | Works on unsorted patient data. |
| Binary search | O(1) | O(log n) | O(log n) | O(1) | Patient IDs are sorted. |
| Selection sort | O(n²) | O(n²) | O(n²) | O(1) | Predictable comparisons and swap counting. |
| Quick sort | O(n log n) | O(n log n) | O(n²) | O(log n) average recursion; O(n) worst | Fast average performance; pivot quality matters. |
| Hash-set duplicate detection | O(n) expected total | O(n) expected total | O(n²) theoretical collisions | O(n) | Composite patient/slot key supports quick duplicate checks. |
| Queue enqueue/dequeue | O(1) | O(1) | O(1) | O(n) total | FIFO for walk-in tokens. |
| Stack push/pop | O(1) | O(1) | O(1) | O(n) total | LIFO for recently viewed patients. |
| Appointment DP | O(n²) in this implementation | O(n²) | O(n²) | O(n) | Computes maximum count of non-overlapping intervals; predecessor search is linear. |
| Earliest-finish greedy | O(n log n) | O(n log n) | O(n log n) | O(n) for sorted/chosen data | Optimal for unweighted interval scheduling. |

## Data-structure choice
A hash set stores the composite `(patient_id, slot)` key and provides expected O(1) membership tests. Repeated list scans can require O(n²) total work over n bookings.
