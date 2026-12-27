"""Set 1 – E-Commerce Catalogue and Traffic Analysis."""
from collections import deque
from time import perf_counter

# Task 1: Binary Search Tree
class Node:
    def __init__(self, value):
        self.value, self.left, self.right = value, None, None

class BST:
    def __init__(self):
        self.root = None

    def insert(self, value):
        if self.root is None:
            self.root = Node(value)
            return
        cur = self.root
        while True:
            if value < cur.value:
                if cur.left is None:
                    cur.left = Node(value); return
                cur = cur.left
            elif value > cur.value:
                if cur.right is None:
                    cur.right = Node(value); return
                cur = cur.right
            else:
                return  # Ignore duplicate categories.

    def search(self, value):
        cur = self.root
        while cur:
            if value == cur.value: return True
            cur = cur.left if value < cur.value else cur.right
        return False

    def inorder(self, node):
        return self.inorder(node.left) + [node.value] + self.inorder(node.right) if node else []

    def preorder(self, node):
        return [node.value] + self.preorder(node.left) + self.preorder(node.right) if node else []

    def postorder(self, node):
        return self.postorder(node.left) + self.postorder(node.right) + [node.value] if node else []

# Task 2: Hash table with separate chaining
class ChainedHashTable:
    def __init__(self, size=7):
        self.buckets = [[] for _ in range(size)]

    def _index(self, key):
        return sum(ord(ch) for ch in key) % len(self.buckets)

    def put(self, key, value):
        bucket = self.buckets[self._index(key)]
        for i, (k, _) in enumerate(bucket):
            if k == key:
                bucket[i] = (key, value); return
        bucket.append((key, value))

    def get(self, key):
        for k, value in self.buckets[self._index(key)]:
            if k == key: return value
        return None

def hash_demo():
    table = ChainedHashTable()
    # "SKU-1" and "SKU-8" intentionally collide under this hash function.
    table.put("SKU-1", "Wireless Mouse")
    table.put("SKU-8", "USB Keyboard")
    print("  Chaining buckets:", table.buckets)
    print("  Collision bucket contains both:", table.get("SKU-1"), "/", table.get("SKU-8"))

    skus = [f"SKU-{i:06d}" for i in range(100_000)]
    built_in = {sku: f"Product-{i}" for i, sku in enumerate(skus)}
    custom = ChainedHashTable(size=200_003)
    for i, sku in enumerate(skus):
        custom.put(sku, f"Product-{i}")
    target = skus[-1]
    start = perf_counter()
    for _ in range(1000): built_in.get(target)
    builtin_time = perf_counter() - start
    start = perf_counter()
    for _ in range(1000): custom.get(target)
    custom_time = perf_counter() - start
    print(f"  100,000 SKU lookups (1,000 repeated lookups): dict={builtin_time:.6f}s, chained table={custom_time:.6f}s")
    print("  Built-in dict is generally preferred for production lookups.")

# Task 3: Directed graph, BFS/DFS order and cycle detection
def bfs(graph, start):
    seen, order, q = {start}, [], deque([start])
    while q:
        u = q.popleft(); order.append(u)
        for v in graph.get(u, []):
            if v not in seen:
                seen.add(v); q.append(v)
    return order

def dfs(graph, start):
    seen, order = set(), []
    def visit(u):
        seen.add(u); order.append(u)
        for v in graph.get(u, []):
            if v not in seen: visit(v)
    visit(start)
    return order

def has_directed_cycle(graph):
    WHITE, GRAY, BLACK = 0, 1, 2
    color = {u: WHITE for u in graph}
    for neighbors in graph.values():
        for v in neighbors: color.setdefault(v, WHITE)
    def visit(u):
        color[u] = GRAY
        for v in graph.get(u, []):
            if color[v] == GRAY: return True
            if color[v] == WHITE and visit(v): return True
        color[u] = BLACK
        return False
    return any(color[u] == WHITE and visit(u) for u in color)

def graph_demo():
    deps = {
        "cart": ["pricing"], "pricing": ["inventory"],
        "inventory": ["payment"], "payment": ["notification"],
        "notification": []
    }
    print("  BFS deployment traversal:", bfs(deps, "cart"))
    print("  DFS deployment traversal:", dfs(deps, "cart"))
    print("  Circular dependency in normal graph:", has_directed_cycle(deps))
    circular = {"cart": ["pricing"], "pricing": ["inventory"], "inventory": ["cart"]}
    print("  Circular dependency after adding inventory -> cart:", has_directed_cycle(circular))

# Task 4: Maximum-sum continuous 3-hour window
def busiest_window(requests):
    if len(requests) < 3: raise ValueError("At least 3 hourly values are required")
    current = sum(requests[:3])
    best, best_start = current, 0
    for i in range(3, len(requests)):
        current += requests[i] - requests[i - 3]
        if current > best:
            best, best_start = current, i - 2
    return best_start, requests[best_start:best_start + 3], best

# Task 5: Two-pointer pair sum in sorted values
def pair_sum(values, target):
    left, right, pairs = 0, len(values) - 1, []
    while left < right:
        total = values[left] + values[right]
        if total == target:
            pairs.append((values[left], values[right]))
            a, b = values[left], values[right]
            while left < right and values[left] == a: left += 1
            while left < right and values[right] == b: right -= 1
        elif total < target: left += 1
        else: right -= 1
    return pairs

def main():
    print("SET 1 – E-COMMERCE CATALOGUE AND TRAFFIC ANALYSIS")
    print("\nTask 1: BST of 15 product categories")
    categories = ["Electronics", "Books", "Clothing", "Computers", "Cameras", "Audio",
                  "Mobiles", "Fiction", "Non-Fiction", "Men", "Women", "Laptops",
                  "Desktops", "Accessories", "Tablets"]
    tree = BST()
    for item in categories: tree.insert(item)
    print("  Inorder:", tree.inorder(tree.root))
    print("  Preorder:", tree.preorder(tree.root))
    print("  Postorder:", tree.postorder(tree.root))
    print("  Search 'Mobiles':", tree.search("Mobiles"), "| Search 'Toys':", tree.search("Toys"))

    print("\nTask 2: SKU hashing")
    hash_demo()

    print("\nTask 3: Microservice dependency graph")
    graph_demo()

    print("\nTask 4: Busiest continuous 3-hour window")
    hourly = [120, 150, 180, 210, 190, 170, 160, 220, 250, 230, 200, 180,
              140, 130, 160, 190, 210, 240, 260, 230, 200, 170, 150, 130]
    start, window, total = busiest_window(hourly)
    print(f"  Start hour={start:02d}:00, values={window}, total={total}, average={total/3:.2f} requests/min")

    print("\nTask 5: Gift-card pair sum")
    values, target = [10, 15, 20, 25, 30, 35, 40, 45, 50], 60
    print(f"  Values={values}, target={target}")
    print("  Matching pairs:", pair_sum(values, target))

if __name__ == "__main__":
    main()
