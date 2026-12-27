# Set 2 – Complexity Table and Test Cases

| Task | Technique | Time complexity | Auxiliary space | Reason |
|---|---|---:|---:|---|
| 1. Claim ID BST | BST insert/search/traversals | Average O(log n) insert/search; worst O(n); traversal O(n) | O(h) | Inorder traversal visits IDs in ascending order. |
| 2. Duplicate claims | Normalize key + hash set/dictionary | Expected O(n) total | O(n) | Case-folding and removing whitespace makes formatting variants share a key; hash lookup detects repeats. |
| 3. Approval stages | BFS shortest path; DFS cycle detection | O(V+E) | O(V) | BFS finds the fewest-edge path in an unweighted graph; DFS detects a directed back edge. |
| 4. Consecutive high-claim days | Single-pass run counter (sliding scan) | O(n) | O(1) | Tracks the current and longest consecutive run without storing windows. |
| 5. Merge regional lists | Two pointers | O(n+m) | O(n+m) output | Both inputs are already sorted; compare their current elements and append the smaller. |

## Test coverage
- Duplicate claim formatting: `POL 88-A` and `pol88-a` normalize to the same key.
- Duplicate with extra spaces: `POL-19` and ` POL-19 ` normalize to the same key.
- Empty duplicate input returns an empty list.
- Empty graph produces no path between unrelated vertices.
- Empty daily counts produce a zero-length result.
- Merging an empty list with a sorted list returns the sorted list unchanged.

## Collision handling
A hash table maps keys to buckets. Different keys may map to the same bucket (collision). Separate chaining stores multiple entries in that bucket; a dictionary also checks key equality after hashing, so a collision does not mean two different keys are treated as equal.
