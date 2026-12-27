# Set 3 – Algorithm Explanation and Complexity

| Task | Technique | Time complexity | Auxiliary space | Reason |
|---|---|---:|---:|---|
| 1. Hub code storage | BST insert/search/height | Average O(log n) insert/search; worst O(n); height calculation O(n) | O(h) recursion for height | BST keeps values ordered; sorted insertion creates a skewed tree. |
| 2. Repeated parcel scans | Hash set using `(tracking_number, hub_code)` | Expected O(n) total | O(n) | A composite key identifies a parcel scanned more than once at the same hub. |
| 3. Hub routing | Adjacency list, BFS and DFS | O(V+E) | O(V) | BFS returns a route with the fewest hops; DFS lists reachable hubs. |
| 4. Best 4-hour window | Fixed-size sliding window | O(n) | O(1) | Updates the sum by adding the incoming hour and removing the outgoing hour. |
| 5. Palindrome route | Normalize then two pointers | O(n) | O(n) for normalized text | Compares characters from both ends while ignoring case and separators. |

## Graph adjacency list used (10 hubs)

```text
HUB-A: HUB-B, HUB-C
HUB-B: HUB-D, HUB-E
HUB-C: HUB-F
HUB-D: HUB-G
HUB-E: HUB-G, HUB-H
HUB-F: HUB-H
HUB-G: HUB-I
HUB-H: HUB-I
HUB-I: HUB-J
HUB-J: (no outgoing route)
```

## Key observations
- Height is measured in edges: an empty tree has height `-1`, and a leaf has height `0`.
- Inserting sorted keys into an ordinary, unbalanced BST produces a chain; its height becomes `n-1` and operations can become O(n).
- The graph is directed: an edge `A -> B` means a direct route from A to B, not necessarily the reverse.
- The palindrome check removes punctuation, spaces, and separators, then compares the remaining alphanumeric sequence without case sensitivity.
