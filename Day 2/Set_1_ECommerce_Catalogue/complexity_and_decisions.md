# Set 1 – Complexity and Decision Table

| Task | Technique | Time complexity | Auxiliary space | Reason |
|---|---|---:|---:|---|
| 1. Category BST | BST insert/search and three traversals | Average O(log n) insert/search; worst O(n); each traversal O(n) | O(h) recursive traversal | Maintains ordered categories; inorder produces sorted values. |
| 2. SKU lookup | Separate chaining and Python `dict` | Expected O(1) lookup; worst O(n) | O(n) | Chaining stores colliding keys in a bucket; dictionary is the practical built-in map. |
| 3. Deployment dependencies | Directed graph, BFS, DFS cycle detection | O(V+E) | O(V) | Adjacency lists efficiently represent service dependencies; DFS detects back edges. |
| 4. Busiest 3-hour period | Fixed-size sliding window | O(24) = O(n) | O(1) | Reuses the previous sum instead of recalculating each three-hour total. |
| 5. Gift-card pairs | Two pointers on sorted values | O(n) | O(k) for k returned pairs | Moves the left or right pointer based on whether the sum is below or above target. |

## Decision table

| Problem | Data structure / pattern | Why selected |
|---|---|---|
| Browse categories and traverse | Binary Search Tree | Supports ordered insertion/search and sorted inorder traversal. |
| Find SKU quickly | Hash table with chaining / `dict` | Hash-based key lookup is expected constant time; chaining handles collisions. |
| Order microservice deployment | Directed adjacency-list graph + BFS/DFS | Dependencies are relationships between services; graph traversal explores them. |
| Find peak 3-hour traffic | Sliding window | The window has a fixed length and adjacent windows overlap. |
| Find gift-card combinations | Two pointers | Input is already sorted, so pairs can be found in one pass. |

**Notes:** BST complexities depend on tree height `h`; a balanced tree has `h = O(log n)`, while a skewed tree has `h = O(n)`. Hash-table timings depend on machine load and key distribution.
