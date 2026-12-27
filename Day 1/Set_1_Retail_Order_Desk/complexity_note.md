# Set 1 — Complexity and Data-Structure Rationale

| Task / technique | Best time | Average time | Worst time | Auxiliary space | Reason |
|---|---:|---:|---:|---:|---|
| Linear search | O(1) | O(n) | O(n) | O(1) | Works without sorting, but may inspect every order. |
| Binary search | O(1) | O(log n) | O(log n) | O(1) | Efficient when order IDs are sorted. |
| Bubble sort (early exit) | O(n) | O(n²) | O(n²) | O(1) | Simple quadratic baseline. |
| Merge sort | O(n log n) | O(n log n) | O(n log n) | O(n) | Predictable scalable sorting. |
| Python `sorted` (Timsort) | O(n) on already ordered input | O(n log n) | O(n log n) | O(n) | Optimized stable built-in sorting. |
| Hash-set duplicate detection | O(n) expected total | O(n) expected total | O(n²) theoretical collisions | O(n) | Composite key gives expected constant-time membership. |
| Stack push/pop | O(1) | O(1) | O(1) | O(n) total | LIFO supports undo-last-edit. |
| Queue enqueue/dequeue* | O(1) | O(1) | O(1) | O(n) total | FIFO preserves dispatch order. |
| Greedy change | O(d log d + k) | O(d log d + k) | O(d log d + k) | O(k) | Fast, but not always optimal. |
| DP change | O(amount × d) | O(amount × d) | O(amount × d) | O(amount) | Finds minimum coins for arbitrary denominations. |

*The simple custom queue uses a front index; dequeue is O(1), with occasional retained storage until the queue is discarded.

## Greedy counterexample
For amount 6 and denominations `[1, 3, 4]`, greedy chooses `4 + 1 + 1` (3 coins). Dynamic programming chooses `3 + 3` (2 coins), proving greedy is not always optimal.
