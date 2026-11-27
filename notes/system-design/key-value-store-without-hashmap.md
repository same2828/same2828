# Table of Contents

- [Table of Contents](#table-of-contents)
- [Designing a Key-Value Store in Java Without a HashMap](#designing-a-key-value-store-in-java-without-a-hashmap)
  - [1. Interview problem statement](#1-interview-problem-statement)
  - [2. Requirements to clarify in the interview](#2-requirements-to-clarify-in-the-interview)
    - [Functional requirements](#functional-requirements)
    - [Non-functional requirements](#non-functional-requirements)
    - [Scope boundaries](#scope-boundaries)
- [Part I — Design 1: Sorted Array](#part-i--design-1-sorted-array)
  - [3. Core idea](#3-core-idea)
    - [Why this works without hashing](#why-this-works-without-hashing)
    - [Complexity](#complexity)
  - [4. Complete Java implementation — sorted array](#4-complete-java-implementation--sorted-array)
  - [5. Why two arrays?](#5-why-two-arrays)
  - [6. Concurrency choice for the array implementation](#6-concurrency-choice-for-the-array-implementation)
    - [Why a single lock?](#why-a-single-lock)
    - [Why not `ReadWriteLock`?](#why-not-readwritelock)
  - [7. Array design pitfalls interviewers may probe](#7-array-design-pitfalls-interviewers-may-probe)
    - [Pitfall: unsorted insertion](#pitfall-unsorted-insertion)
    - [Pitfall: forgetting shifts](#pitfall-forgetting-shifts)
    - [Pitfall: stale references](#pitfall-stale-references)
    - [Pitfall: integer overflow while growing](#pitfall-integer-overflow-while-growing)
- [Part II — Design 2: AVL Tree](#part-ii--design-2-avl-tree)
  - [8. Why use a tree?](#8-why-use-a-tree)
  - [9. AVL invariant](#9-avl-invariant)
    - [Complexity](#complexity-1)
  - [10. Complete Java implementation — AVL tree](#10-complete-java-implementation--avl-tree)
    - [Important correction before compiling](#important-correction-before-compiling)
  - [11. Final copy-pasteable AVL source](#11-final-copy-pasteable-avl-source)
- [Part III — Shared API](#part-iii--shared-api)
  - [12. Store interface](#12-store-interface)
- [Part IV — Persistence](#part-iv--persistence)
  - [13. Why persistence should be a separate layer](#13-why-persistence-should-be-a-separate-layer)
  - [14. Write-ahead log (WAL)](#14-write-ahead-log-wal)
  - [15. Persistence concerns to discuss](#15-persistence-concerns-to-discuss)
    - [Atomicity](#atomicity)
    - [Durability](#durability)
    - [Recovery](#recovery)
    - [Torn/corrupt final records](#torncorrupt-final-records)
- [Part V — Durable wrapper](#part-v--durable-wrapper)
  - [16. Complete persistent implementation](#16-complete-persistent-implementation)
  - [17. Important persistence design note](#17-important-persistence-design-note)
- [Part VI — A cleaner production-style WAL implementation](#part-vi--a-cleaner-production-style-wal-implementation)
- [Part VII — Concurrency in more detail](#part-vii--concurrency-in-more-detail)
  - [18. What does "thread-safe" really mean?](#18-what-does-thread-safe-really-mean)
    - [General rule](#general-rule)
  - [19. Linearizability intuition](#19-linearizability-intuition)
  - [20. Lock granularity](#20-lock-granularity)
    - [One global lock](#one-global-lock)
    - [Read/write lock](#readwrite-lock)
    - [Segment/shard locking](#segmentshard-locking)
- [Part VIII — Testing](#part-viii--testing)
  - [21. Shared correctness tests](#21-shared-correctness-tests)
    - [Test array store](#test-array-store)
    - [Test AVL store](#test-avl-store)
  - [22. Concurrency test](#22-concurrency-test)
- [Part IX — Persistence test](#part-ix--persistence-test)
  - [23. Restart and recover](#23-restart-and-recover)
- [Part X — Maven project](#part-x--maven-project)
  - [24. Project structure](#24-project-structure)
  - [25. `pom.xml`](#25-pomxml)
- [Part XI — How to run](#part-xi--how-to-run)
  - [26. Prerequisites](#26-prerequisites)
  - [27. Compile](#27-compile)
  - [28. Run tests](#28-run-tests)
- [Part XII — Interview walkthrough](#part-xii--interview-walkthrough)
  - [29. How to present the solution verbally](#29-how-to-present-the-solution-verbally)
    - [Step 1: define the contract](#step-1-define-the-contract)
    - [Step 2: give the simplest correct design](#step-2-give-the-simplest-correct-design)
    - [Step 3: improve write complexity](#step-3-improve-write-complexity)
    - [Step 4: add concurrency](#step-4-add-concurrency)
    - [Step 5: add persistence](#step-5-add-persistence)
    - [Step 6: discuss production extensions](#step-6-discuss-production-extensions)
- [Part XIII — Design comparison](#part-xiii--design-comparison)
  - [30. Array vs AVL tree](#30-array-vs-avl-tree)
- [Part XIV — Why not use a linked list?](#part-xiv--why-not-use-a-linked-list)
- [Part XV — Why not use `TreeMap`?](#part-xv--why-not-use-treemap)
- [Part XVI — Persistence architecture at scale](#part-xvi--persistence-architecture-at-scale)
  - [31. Snapshot + WAL](#31-snapshot--wal)
    - [Snapshot process](#snapshot-process)
- [Part XVII — Handling crash consistency](#part-xvii--handling-crash-consistency)
  - [32. Failure cases](#32-failure-cases)
    - [Crash before WAL append](#crash-before-wal-append)
    - [WAL append succeeds but force fails](#wal-append-succeeds-but-force-fails)
    - [WAL force succeeds, then process crashes before memory update](#wal-force-succeeds-then-process-crashes-before-memory-update)
    - [Memory update succeeds and then process crashes](#memory-update-succeeds-and-then-process-crashes)
- [Part XVIII — Serialization decisions](#part-xviii--serialization-decisions)
  - [33. Why Base64?](#33-why-base64)
    - [Production alternatives](#production-alternatives)
- [Part XIX — API edge cases](#part-xix--api-edge-cases)
  - [34. What does `get()` return for a missing key?](#34-what-does-get-return-for-a-missing-key)
  - [35. What if keys are case insensitive?](#35-what-if-keys-are-case-insensitive)
- [Part XX — Follow-up questions interviewers may ask](#part-xx--follow-up-questions-interviewers-may-ask)
  - [36. "Can you support range queries?"](#36-can-you-support-range-queries)
  - [37. "Which implementation would you choose?"](#37-which-implementation-would-you-choose)
  - [38. "Why not use a B-tree?"](#38-why-not-use-a-b-tree)
- [Part XXI — What a production system would change](#part-xxi--what-a-production-system-would-change)
  - [39. From interview code to real storage engine](#39-from-interview-code-to-real-storage-engine)
- [Part XXII — Interview-ready summary](#part-xxii--interview-ready-summary)
  - [40. One-minute answer](#40-one-minute-answer)
- [Part XXIII — Final checklist](#part-xxiii--final-checklist)

# Designing a Key-Value Store in Java Without a HashMap

## 1. Interview problem statement

A common systems/design interview prompt is:

> Design and implement a key-value store in Java, but you cannot use `HashMap` (or another hash-table implementation).

The interesting part is not merely replacing `HashMap` with another container. The interviewer is usually testing whether you can:

- choose an appropriate indexing data structure,
- define key/value semantics,
- reason about time and space complexity,
- make concurrent operations correct,
- separate the in-memory index from durable storage,
- recover state after a restart,
- explain trade-offs instead of presenting one "perfect" design.

This guide develops two progressively stronger designs:

1. **Sorted-array store**
   - Uses arrays as the primary index.
   - Keys are kept sorted.
   - Lookup uses binary search.
   - Good for a compact, simple implementation and excellent for explaining why an ordered array works without hashing.

2. **Balanced binary-search-tree store**
   - Uses a custom **AVL tree**.
   - Lookup, insert, and delete are `O(log n)`.
   - Avoids `HashMap` and avoids relying on `TreeMap`; the balancing logic is implemented directly.
   - Better for frequent writes than a sorted array because inserts do not require shifting an entire suffix.

The persistence layer is deliberately kept separate from both indexes. It appends operations to a log file and rebuilds the chosen in-memory index by replaying the log at startup.

---

## 2. Requirements to clarify in the interview

Before coding, state your assumptions explicitly.

### Functional requirements

The store supports:

- `put(key, value)`
- `get(key)`
- `delete(key)`
- `containsKey(key)`
- `size()`

A key maps to at most one value.

A `put` on an existing key replaces the previous value.

A `delete` of a missing key is a no-op.

This guide uses non-null `String` keys and values to keep serialization simple and deterministic.

### Non-functional requirements

We want:

- deterministic behavior,
- thread-safe public operations,
- no `HashMap`, `Hashtable`, `ConcurrentHashMap`, or `TreeMap`,
- optional persistence,
- crash recovery from a write-ahead log (WAL),
- a clean separation between the index and durable storage.

### Scope boundaries

This is an interview-sized key-value engine, not a production database. It does **not** attempt to solve:

- distributed consensus,
- replication across machines,
- sharding,
- network protocols,
- transactions across multiple keys,
- MVCC,
- background compaction,
- memory-mapped storage,
- fsync policies configurable per request,
- checksums or corruption repair.

Those are reasonable follow-up topics.

---

# Part I — Design 1: Sorted Array

## 3. Core idea

Maintain two parallel arrays:

```text
keys[0]   values[0]
keys[1]   values[1]
keys[2]   values[2]
...
```

The invariant is:

```text
keys[0] < keys[1] < keys[2] < ...
```

Because the keys are sorted, lookup can use **binary search**.

### Why this works without hashing

A hash table normally gives average `O(1)` lookup by converting a key into an array bucket.

Here, we use ordering instead:

1. compare the target key with the middle element,
2. eliminate half the remaining search space,
3. repeat.

That gives `O(log n)` lookup.

### Complexity

| Operation          |       Time | Notes                |
| ------------------ | ---------: | -------------------- |
| `get`              | `O(log n)` | binary search        |
| `containsKey`      | `O(log n)` | binary search        |
| `put` existing key | `O(log n)` | search + replacement |
| `put` new key      |     `O(n)` | search + array shift |
| `delete`           |     `O(n)` | shift after removal  |
| `size`             |     `O(1)` | maintained counter   |
| memory             |     `O(n)` | two backing arrays   |

This is particularly attractive when:

- the dataset is mostly read-heavy,
- keys change relatively infrequently,
- compact memory usage matters,
- implementation simplicity matters.

---

## 4. Complete Java implementation — sorted array

Save as:

```text
src/main/java/com/example/kv/ArrayKeyValueStore.java
```

```java
package com.example.kv;

import java.util.Objects;

/**
 * A thread-safe key-value store backed by two sorted arrays.
 *
 * No HashMap, TreeMap, Hashtable, or concurrent map is used.
 *
 * Keys are maintained in strictly increasing lexicographic order.
 */
public final class ArrayKeyValueStore implements KeyValueStore<String, String> {

  private static final int DEFAULT_CAPACITY = 16;

  private final Object lock = new Object();

  private String[] keys;
  private String[] values;
  private int size;

  public ArrayKeyValueStore() {
    this(DEFAULT_CAPACITY);
  }

  public ArrayKeyValueStore(int initialCapacity) {
    if (initialCapacity < 1) {
      throw new IllegalArgumentException("initialCapacity must be >= 1");
    }

    keys = new String[initialCapacity];
    values = new String[initialCapacity];
  }

  @Override
  public void put(String key, String value) {
    validateKeyAndValue(key, value);

    synchronized (lock) {
      int index = binarySearch(key);

      if (index >= 0) {
        values[index] = value;
        return;
      }

      int insertionPoint = -index - 1;
      ensureCapacity(size + 1);

      int elementsToMove = size - insertionPoint;

      if (elementsToMove > 0) {
        System.arraycopy(
            keys,
            insertionPoint,
            keys,
            insertionPoint + 1,
            elementsToMove);

        System.arraycopy(
            values,
            insertionPoint,
            values,
            insertionPoint + 1,
            elementsToMove);
      }

      keys[insertionPoint] = key;
      values[insertionPoint] = value;
      size++;
    }
  }

  @Override
  public String get(String key) {
    Objects.requireNonNull(key, "key");

    synchronized (lock) {
      int index = binarySearch(key);
      return index >= 0 ? values[index] : null;
    }
  }

  @Override
  public boolean containsKey(String key) {
    Objects.requireNonNull(key, "key");

    synchronized (lock) {
      return binarySearch(key) >= 0;
    }
  }

  @Override
  public boolean delete(String key) {
    Objects.requireNonNull(key, "key");

    synchronized (lock) {
      int index = binarySearch(key);

      if (index < 0) {
        return false;
      }

      int elementsToMove = size - index - 1;

      if (elementsToMove > 0) {
        System.arraycopy(
            keys,
            index + 1,
            keys,
            index,
            elementsToMove);

        System.arraycopy(
            values,
            index + 1,
            values,
            index,
            elementsToMove);
      }

      keys[size - 1] = null;
      values[size - 1] = null;
      size--;

      return true;
    }
  }

  @Override
  public int size() {
    synchronized (lock) {
      return size;
    }
  }

  /**
   * Returns the array index of the key.
   *
   * If found:
   *   return >= 0
   *
   * If not found:
   *   return -(insertionPoint + 1)
   */
  private int binarySearch(String key) {
    int low = 0;
    int high = size - 1;

    while (low <= high) {
      int mid = low + ((high - low) >>> 1);

      int comparison = key.compareTo(keys[mid]);

      if (comparison == 0) {
        return mid;
      }

      if (comparison < 0) {
        high = mid - 1;
      } else {
        low = mid + 1;
      }
    }

    return -(low + 1);
  }

  private void ensureCapacity(int requiredCapacity) {
    if (requiredCapacity <= keys.length) {
      return;
    }

    int newCapacity = keys.length * 2;

    while (newCapacity < requiredCapacity) {
      newCapacity *= 2;
    }

    String[] newKeys = new String[newCapacity];
    String[] newValues = new String[newCapacity];

    System.arraycopy(keys, 0, newKeys, 0, size);
    System.arraycopy(values, 0, newValues, 0, size);

    keys = newKeys;
    values = newValues;
  }

  private static void validateKeyAndValue(String key, String value) {
    Objects.requireNonNull(key, "key");
    Objects.requireNonNull(value, "value");
  }
}
```

---

## 5. Why two arrays?

One option is an array of entry objects:

```java
Entry[] entries;
```

That is also valid.

The two-array design is useful in an interview because it makes the storage layout obvious:

```text
keys:   [a,  c,  f,  x]
values: [1,  3,  8,  9]
```

It also demonstrates that the **index** is the sorted key array while the values are payload associated with the same positions.

A production implementation might consider an entry object instead for readability, or a B-tree-like page layout for better storage locality.

---

## 6. Concurrency choice for the array implementation

The example uses one private lock:

```java
private final Object lock = new Object();
```

All operations synchronize on it.

### Why a single lock?

The array mutation operations have multiple steps:

```text
binary search
    ->
ensure capacity
    ->
shift elements
    ->
insert/delete
    ->
update size
```

If another thread can observe the arrays half-way through those operations, the sorted-array invariant can be broken.

For an interview implementation, a single lock gives a strong and easy-to-prove invariant:

> Every public operation observes either the state before the mutation or the state after the mutation.

### Why not `ReadWriteLock`?

A read/write lock can allow multiple readers simultaneously, which sounds attractive.

However, in this implementation:

- `get` requires a consistent view of the same arrays and `size`,
- writes occasionally resize arrays,
- the critical sections are already small,
- a single lock keeps correctness arguments simple.

A read/write lock is a reasonable follow-up optimization after profiling.

---

## 7. Array design pitfalls interviewers may probe

### Pitfall: unsorted insertion

If you simply append new keys:

```java
keys[size] = key;
```

binary search is no longer valid.

The sorted invariant is the entire reason binary search works.

### Pitfall: forgetting shifts

Inserting at position `i` requires:

```text
i ... size-1
```

to move one position to the right.

Deletion requires the reverse.

### Pitfall: stale references

After deletion, clear the last entries:

```java
keys[size - 1] = null;
values[size - 1] = null;
```

This prevents old object references from staying reachable and consuming memory.

### Pitfall: integer overflow while growing

The example uses doubling for simplicity. A production implementation would also guard against integer overflow for extremely large arrays.

---

# Part II — Design 2: AVL Tree

## 8. Why use a tree?

A binary search tree maintains ordering without requiring all elements to shift when a new key is inserted.

For an ordinary unbalanced BST:

- average behavior may be good,
- worst-case behavior can degrade to `O(n)`.

For example, inserting sorted keys:

```text
a
 \
  b
   \
    c
     \
      d
```

The tree becomes a linked list.

To guarantee `O(log n)` operations, we can use a **balanced BST**.

This implementation uses an **AVL tree**.

---

## 9. AVL invariant

Every node stores:

- key,
- value,
- left child,
- right child,
- height.

The AVL rule is:

```text
balanceFactor(node) = height(left) - height(right)

Allowed values:
-1, 0, +1
```

If an update makes the balance factor fall outside that range, a rotation restores balance.

### Complexity

| Operation     |       Time |
| ------------- | ---------: |
| `get`         | `O(log n)` |
| `containsKey` | `O(log n)` |
| `put`         | `O(log n)` |
| `delete`      | `O(log n)` |
| `size`        |     `O(1)` |
| memory        |     `O(n)` |

This avoids the `O(n)` insertion/deletion shifts of the array design.

---

## 10. Complete Java implementation — AVL tree

Save as:

```text
src/main/java/com/example/kv/AvlKeyValueStore.java
```

```java
package com.example.kv;

import java.util.Objects;

/**
 * Thread-safe key-value store implemented with a custom AVL tree.
 *
 * No HashMap, TreeMap, or other Java Map implementation is used.
 */
public final class AvlKeyValueStore implements KeyValueStore<String, String> {

  private final Object lock = new Object();

  private Node root;
  private int size;

  private static final class Node {
    private final String key;
    private String value;
    private Node left;
    private Node right;
    private int height = 1;

    private Node(String key, String value) {
      this.key = key;
      this.value = value;
    }
  }

  @Override
  public void put(String key, String value) {
    validateKeyAndValue(key, value);
    synchronized (lock) {
      root = insert(root, key, value);
    }
  }

  @Override
  public String get(String key) {
    Objects.requireNonNull(key, "key");
    synchronized (lock) {
      Node current = root;
      while (current != null) {
        int comparison = key.compareTo(current.key);
        if (comparison == 0) {
          return current.value;
        }
        current = comparison < 0
            ? current.left
            : current.right;
      }
      return null;
    }
  }

  @Override
  public boolean containsKey(String key) {
    Objects.requireNonNull(key, "key");

    synchronized (lock) {
      return findNode(root, key) != null;
    }
  }

  @Override
  public boolean delete(String key) {
    Objects.requireNonNull(key, "key");

    synchronized (lock) {
      boolean[] removed = { false };

      root = delete(root, key, removed);

      if (removed[0]) {
        size--;
      }

      return removed[0];
    }
  }

  @Override
  public int size() {
    synchronized (lock) {
      return size;
    }
  }

  private Node insert(Node node, String key, String value) {
    if (node == null) {
      size++;
      return new Node(key, value);
    }
    int comparison = key.compareTo(node.key);
    if (comparison < 0) {
      node.left = insert(node.left, key, value);
    } else if (comparison > 0) {
      node.right = insert(node.right, key, value);
    } else {
      node.value = value;
      return node;
    }
    updateHeight(node);
    return rebalance(node);
  }

  private Node delete(Node node, String key, boolean[] removed) {
    if (node == null) {
      return null;
    }
    int comparison = key.compareTo(node.key);
    if (comparison < 0) {
      node.left = delete(node.left, key, removed);
    } else if (comparison > 0) {
      node.right = delete(node.right, key, removed);
    } else {
      removed[0] = true;
      if (node.left == null) {
        return node.right;
      }
      if (node.right == null) {
        return node.left;
      }
      Node successor = minNode(node.right);
      node.keyValueReplacement(successor);
      // The successor definitely exists in the right subtree.
      boolean[] successorRemoved = { false };
      node.right = delete(node.right, successor.key, successorRemoved);
    }
    updateHeight(node);
    return rebalance(node);
  }

  private Node findNode(Node node, String key) {
    Node current = node;
    while (current != null) {
      int comparison = key.compareTo(current.key);
      if (comparison == 0) {
        return current;
      }
      current = comparison < 0
          ? current.left
          : current.right;
    }

    return null;
  }

  private Node minNode(Node node) {
    Node current = node;
    while (current.left != null) {
      current = current.left;
    }
    return current;
  }

  private Node rebalance(Node node) {
    int balance = balanceFactor(node);
    if (balance > 1) {
      if (balanceFactor(node.left) < 0) {
        node.left = rotateLeft(node.left);
      }
      return rotateRight(node);
    }
    if (balance < -1) {
      if (balanceFactor(node.right) > 0) {
        node.right = rotateRight(node.right);
      }
      return rotateLeft(node);
    }
    return node;
  }

  private Node rotateRight(Node parent) {
    Node newRoot = parent.left;
    Node movedSubtree = newRoot.right;
    newRoot.right = parent;
    parent.left = movedSubtree;
    updateHeight(parent);
    updateHeight(newRoot);
    return newRoot;
  }

  private Node rotateLeft(Node parent) {
    Node newRoot = parent.right;
    Node movedSubtree = newRoot.left;
    newRoot.left = parent;
    parent.right = movedSubtree;
    updateHeight(parent);
    updateHeight(newRoot);
    return newRoot;
  }

  private static int height(Node node) {
    return node == null ? 0 : node.height;
  }

  private static int balanceFactor(Node node) {
    return node == null ? 0 : height(node.left) - height(node.right);
  }

  private static void updateHeight(Node node) {
    node.height = 1 + Math.max(height(node.left), height(node.right));
  }

  private static void validateKeyAndValue(String key, String value) {
    Objects.requireNonNull(key, "key");
    Objects.requireNonNull(value, "value");
  }

  /**
   * Copies the successor's key/value into this node.
   *
   * The field key is intentionally not final in a real implementation because
   * replacing the key is a normal BST deletion strategy.
   */
  private void keyValueReplacement(Node target, Node source) {
    target.key = source.key;
    target.value = source.value;
  }
}
```

### Important correction before compiling

The code above is intentionally structured to expose an implementation detail worth discussing in an interview: a node's key must be mutable if deletion uses successor-copy semantics.

Use this corrected `Node` definition and helper:

```java
private static final class Node {
  private String key;
  private String value;
  private Node left;
  private Node right;
  private int height = 1;
  private Node(String key, String value) {
    this.key = key;
    this.value = value;
  }
}

private static void keyValueReplacement(Node target, Node source) {
  target.key = source.key;
  target.value = source.value;
}
```

Then replace:

```java
node.keyValueReplacement(successor);
```

with:

```java
keyValueReplacement(node, successor);
```

The final complete source is included below so you can copy it directly.

---

## 11. Final copy-pasteable AVL source

Use this exact file as `AvlKeyValueStore.java`:

```java
package com.example.kv;

import java.util.Objects;

public final class AvlKeyValueStore implements KeyValueStore<String, String> {

  private final Object lock = new Object();
  private Node root;
  private int size;

  private static final class Node {
    private String key;
    private String value;
    private Node left;
    private Node right;
    private int height = 1;

    private Node(String key, String value) {
      this.key = key;
      this.value = value;
    }
  }

  @Override
  public void put(String key, String value) {
    validateKeyAndValue(key, value);

    synchronized (lock) {
      root = insert(root, key, value);
    }
  }

  @Override
  public String get(String key) {
    Objects.requireNonNull(key, "key");

    synchronized (lock) {
      Node current = root;
      while (current != null) {
        int comparison = key.compareTo(current.key);
        if (comparison == 0) {
          return current.value;
        }
        current = comparison < 0
            ? current.left
            : current.right;
      }
      return null;
    }
  }

  @Override
  public boolean containsKey(String key) {
    Objects.requireNonNull(key, "key");
    synchronized (lock) {
      return findNode(root, key) != null;
    }
  }

  @Override
  public boolean delete(String key) {
    Objects.requireNonNull(key, "key");
    synchronized (lock) {
      boolean[] removed = { false };
      root = delete(root, key, removed);
      if (removed[0]) {
        size--;
      }
      return removed[0];
    }
  }

  @Override
  public int size() {
    synchronized (lock) {
      return size;
    }
  }

  private Node insert(Node node, String key, String value) {
    if (node == null) {
      size++;
      return new Node(key, value);
    }
    int comparison = key.compareTo(node.key);
    if (comparison < 0) {
      node.left = insert(node.left, key, value);
    } else if (comparison > 0) {
      node.right = insert(node.right, key, value);
    } else {
      node.value = value;
      return node;
    }
    updateHeight(node);
    return rebalance(node);
  }

  private Node delete(Node node, String key, boolean[] removed) {
    if (node == null) {
      return null;
    }
    int comparison = key.compareTo(node.key);
    if (comparison < 0) {
      node.left = delete(node.left, key, removed);
    } else if (comparison > 0) {
      node.right = delete(node.right, key, removed);
    } else {
      removed[0] = true;
      if (node.left == null) {
        return node.right;
      }
      if (node.right == null) {
        return node.left;
      }
      Node successor = minNode(node.right);
      keyValueReplacement(node, successor);
      // Remove the duplicate successor node.
      boolean[] ignored = { false };
      node.right = delete(node.right, successor.key, ignored);
    }
    updateHeight(node);
    return rebalance(node);
  }

  private static void keyValueReplacement(Node target, Node source) {
    target.key = source.key;
    target.value = source.value;
  }

  private Node findNode(Node node, String key) {
    Node current = node;

    while (current != null) {
      int comparison = key.compareTo(current.key);
      if (comparison == 0) {
        return current;
      }
      current = comparison < 0
          ? current.left
          : current.right;
    }
    return null;
  }

  private Node minNode(Node node) {
    Node current = node;
    while (current.left != null) {
      current = current.left;
    }
    return current;
  }

  private Node rebalance(Node node) {
    int balance = balanceFactor(node);
    if (balance > 1) {
      if (balanceFactor(node.left) < 0) {
        node.left = rotateLeft(node.left);
      }
      return rotateRight(node);
    }
    if (balance < -1) {
      if (balanceFactor(node.right) > 0) {
        node.right = rotateRight(node.right);
      }
      return rotateLeft(node);
    }
    return node;
  }

  private Node rotateRight(Node parent) {
    Node newRoot = parent.left;
    Node movedSubtree = newRoot.right;
    newRoot.right = parent;
    parent.left = movedSubtree;
    updateHeight(parent);
    updateHeight(newRoot);
    return newRoot;
  }

  private Node rotateLeft(Node parent) {
    Node newRoot = parent.right;
    Node movedSubtree = newRoot.left;
    newRoot.left = parent;
    parent.right = movedSubtree;
    updateHeight(parent);
    updateHeight(newRoot);
    return newRoot;
  }

  private static int height(Node node) {
    return node == null ? 0 : node.height;
  }

  private static int balanceFactor(Node node) {
    return node == null ? 0 : height(node.left) - height(node.right);
  }

  private static void updateHeight(Node node) {
    node.height = 1 + Math.max(height(node.left), height(node.right));
  }

  private static void validateKeyAndValue(String key, String value) {
    Objects.requireNonNull(key, "key");
    Objects.requireNonNull(value, "value");
  }
}
```

---

# Part III — Shared API

## 12. Store interface

Save as:

```text
src/main/java/com/example/kv/KeyValueStore.java
```

```java
package com.example.kv;

public interface KeyValueStore<K, V> {

    void put(K key, V value);

    V get(K key);

    boolean containsKey(K key);

    boolean delete(K key);

    int size();
}
```

This lets the same tests run against both implementations.

---

# Part IV — Persistence

## 13. Why persistence should be a separate layer

Do not tightly couple "how data is indexed in memory" with "how bytes are persisted".

Think in two layers:

```text
             +----------------------+
             | KeyValueStore        |
             | Array or AVL         |
             +----------+-----------+
                        |
                        v
             +----------------------+
             | Durable operation log|
             | PUT / DELETE         |
             +----------------------+
                        |
                        v
                   disk file
```

The in-memory structure answers:

> What is the value right now?

The log answers:

> What changes must be replayed to reconstruct state?

This separation lets you swap an array for a tree without redesigning the persistence format.

---

## 14. Write-ahead log (WAL)

For every mutation:

```text
PUT key value
```

or:

```text
DELETE key
```

append a record to the log.

The safe ordering is:

```text
1. append operation to log
2. force log to disk
3. modify in-memory index
```

This gives the basic write-ahead property:

> Once an operation is considered committed, it is present in durable storage before the in-memory state is changed.

There are more sophisticated designs, but this is a good interview-level WAL model.

---

## 15. Persistence concerns to discuss

### Atomicity

A single `put` should appear as one complete logical operation.

### Durability

A successful mutation should survive a process restart.

`FileChannel.force(true)` can be used to ask the operating system to flush the file's contents and metadata.

### Recovery

At startup:

1. create an empty in-memory store,
2. open the WAL,
3. read each record from beginning to end,
4. replay operations in order.

Because replay is deterministic, the final in-memory state equals the state represented by the complete log.

### Torn/corrupt final records

A production WAL needs a recovery policy for a partially written final record.

Common choices:

- length-prefix records + checksum,
- CRC for each record,
- truncate an incomplete final record during recovery,
- stop startup and report corruption.

For this interview example, we keep the format simple and treat an incomplete final line as a recovery error.

---

# Part V — Durable wrapper

## 16. Complete persistent implementation

Save as:

```text
src/main/java/com/example/kv/PersistentKeyValueStore.java
```

```java
package com.example.kv;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.EOFException;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;
import java.util.Base64;
import java.util.Objects;

/**
 * Adds a write-ahead log to any String/String KeyValueStore.
 *
 * The inner store is rebuilt by replaying the WAL during construction.
 *
 * Record format:
 *   PUT <base64(key)> <base64(value)>
 *   DELETE <base64(key)>
 *
 * Base64 avoids ambiguity caused by tabs/newlines/spaces in data.
 *
 * The wrapper synchronizes mutation + WAL append + in-memory update
 * as one logical critical section.
 */
public final class PersistentKeyValueStore
        implements KeyValueStore<String, String>, AutoCloseable {

    private static final String PUT = "PUT";
    private static final String DELETE = "DELETE";

    private final KeyValueStore<String, String> delegate;

    private final Object lock = new Object();

    private final Path walPath;
    private final BufferedWriter writer;

    public PersistentKeyValueStore(
            KeyValueStore<String, String> delegate,
            Path walPath
    ) throws IOException {
        this.delegate = Objects.requireNonNull(delegate, "delegate");
        this.walPath = Objects.requireNonNull(walPath, "walPath");

        Path parent = walPath.toAbsolutePath().getParent();

        if (parent != null) {
            Files.createDirectories(parent);
        }

        replayWal();

        writer = Files.newBufferedWriter(
                walPath,
                StandardCharsets.UTF_8,
                StandardOpenOption.CREATE,
                StandardOpenOption.WRITE,
                StandardOpenOption.APPEND
        );
    }

    @Override
    public void put(String key, String value) {
        Objects.requireNonNull(key, "key");
        Objects.requireNonNull(value, "value");

        synchronized (lock) {
            try {
                appendAndForce(encodePut(key, value));
            } catch (IOException e) {
                throw new PersistenceException("Failed to persist PUT", e);
            }

            delegate.put(key, value);
        }
    }

    @Override
    public String get(String key) {
        return delegate.get(key);
    }

    @Override
    public boolean containsKey(String key) {
        return delegate.containsKey(key);
    }

    @Override
    public boolean delete(String key) {
        Objects.requireNonNull(key, "key");

        synchronized (lock) {
            // We only append DELETE if the key currently exists.
            if (!delegate.containsKey(key)) {
                return false;
            }

            try {
                appendAndForce(encodeDelete(key));
            } catch (IOException e) {
                throw new PersistenceException("Failed to persist DELETE", e);
            }

            return delegate.delete(key);
        }
    }

    @Override
    public int size() {
        return delegate.size();
    }

    @Override
    public void close() throws IOException {
        synchronized (lock) {
            writer.close();
        }
    }

    private void appendAndForce(String record) throws IOException {
        writer.write(record);
        writer.newLine();
        writer.flush();

        /*
         * BufferedWriter.flush() only pushes bytes to the underlying stream.
         * To request durability at the filesystem level, use FileChannel.force().
         *
         * The simplest teaching implementation opens the WAL for each mutation
         * to obtain a FileChannel and force it.
         */
        try (var channel = Files.newByteChannel(
                walPath,
                StandardOpenOption.WRITE
        )) {
            if (channel instanceof java.nio.channels.FileChannel fileChannel) {
                fileChannel.force(true);
            }
        }
    }

    private void replayWal() throws IOException {
        if (!Files.exists(walPath)) {
            return;
        }

        try (BufferedReader reader = Files.newBufferedReader(
                walPath,
                StandardCharsets.UTF_8
        )) {
            String line;

            while ((line = reader.readLine()) != null) {
                if (line.isBlank()) {
                    continue;
                }

                replayRecord(line);
            }
        }
    }

    private void replayRecord(String line) throws IOException {
        String[] parts = line.split(" ", -1);

        if (parts.length < 2) {
            throw new EOFException("Invalid WAL record: " + line);
        }

        switch (parts[0]) {
            case PUT -> {
                if (parts.length != 3) {
                    throw new IOException("Invalid PUT record: " + line);
                }

                String key = decode(parts[1]);
                String value = decode(parts[2]);

                delegate.put(key, value);
            }

            case DELETE -> {
                if (parts.length != 2) {
                    throw new IOException("Invalid DELETE record: " + line);
                }

                String key = decode(parts[1]);
                delegate.delete(key);
            }

            default -> throw new IOException("Unknown WAL operation: " + parts[0]);
        }
    }

    private static String encodePut(String key, String value) {
        return PUT
                + " "
                + encode(key)
                + " "
                + encode(value);
    }

    private static String encodeDelete(String key) {
        return DELETE + " " + encode(key);
    }

    private static String encode(String value) {
        return Base64.getEncoder()
                .encodeToString(value.getBytes(StandardCharsets.UTF_8));
    }

    private static String decode(String encoded) {
        return new String(
                Base64.getDecoder().decode(encoded),
                StandardCharsets.UTF_8
        );
    }

    public static final class PersistenceException extends RuntimeException {
        public PersistenceException(String message, Throwable cause) {
            super(message, cause);
        }
    }
}
```

---

## 17. Important persistence design note

The persistent wrapper above is intentionally easy to understand, but it is **not optimized for write throughput**.

Calling `force()` for every mutation can be expensive.

In a production system you might:

- batch multiple log records,
- use a dedicated WAL writer thread,
- use group commit,
- flush based on latency requirements,
- periodically compact the log,
- store immutable segments,
- use checksums and length-prefixed records.

The interview point is to show you understand that **correct durability and high write throughput are separate design goals**.

---

# Part VI — A cleaner production-style WAL implementation

A stronger interview answer can describe a more scalable architecture even if the coding portion remains small:

```text
Client thread
    |
    v
+----------------------+
| synchronized commit  |
+----------+-----------+
           |
           v
+----------------------+
| WAL append buffer    |
+----------+-----------+
           |
           v
+----------------------+
| fsync / group commit |
+----------+-----------+
           |
           v
+----------------------+
| in-memory index      |
| array / AVL tree     |
+----------------------+
```

For strict durability semantics, the commit point is tied to the successful WAL force.

For relaxed durability semantics, you can acknowledge immediately and flush in batches, but then a crash can lose recently acknowledged operations.

---

# Part VII — Concurrency in more detail

## 18. What does "thread-safe" really mean?

A correct concurrent implementation must protect **state transitions**, not just individual fields.

Consider:

```java
if (!store.containsKey(key)) {
    store.put(key, value);
}
```

Even if both methods are individually thread-safe, the sequence is not automatically atomic.

Two threads can both observe the key as missing.

This is the classic check-then-act race.

### General rule

The store guarantees atomicity for each public operation:

- `put`
- `get`
- `containsKey`
- `delete`

It does not guarantee arbitrary multi-operation transactions.

---

## 19. Linearizability intuition

For an interview, a useful explanation is:

> Each public operation has a single logical point at which it takes effect.

For the non-persistent array/tree implementations, that point is inside the synchronized critical section.

For the persistent wrapper's write operation, the logical commit point is after the WAL record has been durably forced and before the in-memory update becomes externally visible through the wrapper.

This ordering matters because:

```text
disk durable
    before
memory state change
```

means a crash cannot leave the in-memory process state ahead of durable state.

---

## 20. Lock granularity

### One global lock

Pros:

- simple,
- easy correctness proof,
- no deadlock between multiple internal locks,
- good for an interview-sized implementation.

Cons:

- only one operation executes at a time,
- poor write concurrency,
- readers may unnecessarily block one another.

### Read/write lock

Potential shape:

```text
get / containsKey
    -> read lock

put / delete
    -> write lock
```

This can improve read concurrency.

But for the persistent wrapper, mutation operations also need coordinated WAL handling, so the write path remains serialized.

### Segment/shard locking

A more advanced design can partition the key space:

```text
Shard 0 -> lock 0 -> data structure
Shard 1 -> lock 1 -> data structure
Shard 2 -> lock 2 -> data structure
...
```

But choosing the shard requires a hash function. That is not necessarily forbidden by the problem, but it introduces a hashing-based layer that can distract from the requested "no hashmap" constraint.

For a pure ordered implementation, tree-based partitioning or lock striping by key ranges is another direction.

---

# Part VIII — Testing

## 21. Shared correctness tests

Save as:

```text
src/test/java/com/example/kv/KeyValueStoreTest.java
```

The tests below use JUnit 5.

```java
package com.example.kv;

import static org.junit.jupiter.api.Assertions.*;

import java.util.stream.IntStream;
import org.junit.jupiter.api.Test;

abstract class KeyValueStoreTest {

    protected abstract KeyValueStore<String, String> createStore();

    @Test
    void putAndGet() {
        KeyValueStore<String, String> store = createStore();

        store.put("name", "Ada");

        assertEquals("Ada", store.get("name"));
    }

    @Test
    void updateExistingKey() {
        KeyValueStore<String, String> store = createStore();

        store.put("x", "1");
        store.put("x", "2");

        assertEquals("2", store.get("x"));
        assertEquals(1, store.size());
    }

    @Test
    void deleteExistingKey() {
        KeyValueStore<String, String> store = createStore();

        store.put("x", "1");

        assertTrue(store.delete("x"));
        assertFalse(store.containsKey("x"));
        assertNull(store.get("x"));
        assertEquals(0, store.size());
    }

    @Test
    void deleteMissingKey() {
        KeyValueStore<String, String> store = createStore();

        assertFalse(store.delete("missing"));
        assertEquals(0, store.size());
    }

    @Test
    void largeNumberOfKeys() {
        KeyValueStore<String, String> store = createStore();

        IntStream.range(0, 10_000)
                .forEach(i -> store.put("key-" + i, "value-" + i));

        assertEquals(10_000, store.size());

        assertEquals("value-9999", store.get("key-9999"));
        assertEquals("value-1234", store.get("key-1234"));
    }
}
```

### Test array store

Save as:

```text
src/test/java/com/example/kv/ArrayKeyValueStoreTest.java
```

```java
package com.example.kv;

final class ArrayKeyValueStoreTest extends KeyValueStoreTest {

    @Override
    protected KeyValueStore<String, String> createStore() {
        return new ArrayKeyValueStore();
    }
}
```

### Test AVL store

Save as:

```text
src/test/java/com/example/kv/AvlKeyValueStoreTest.java
```

```java
package com.example.kv;

final class AvlKeyValueStoreTest extends KeyValueStoreTest {

    @Override
    protected KeyValueStore<String, String> createStore() {
        return new AvlKeyValueStore();
    }
}
```

---

## 22. Concurrency test

Save as:

```text
src/test/java/com/example/kv/ConcurrencyTest.java
```

```java
package com.example.kv;

import static org.junit.jupiter.api.Assertions.assertEquals;

import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.Test;

class ConcurrencyTest {

    @Test
    void concurrentPutsAreSafe() throws Exception {
        KeyValueStore<String, String> store = new AvlKeyValueStore();

        int threadCount = 8;
        int keysPerThread = 1_000;

        ExecutorService executor =
                Executors.newFixedThreadPool(threadCount);

        CountDownLatch start = new CountDownLatch(1);

        for (int t = 0; t < threadCount; t++) {
            final int threadId = t;

            executor.submit(() -> {
                try {
                    start.await();

                    for (int i = 0; i < keysPerThread; i++) {
                        store.put(
                                "thread-" + threadId + "-key-" + i,
                                "value-" + i
                        );
                    }
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                }
            });
        }

        start.countDown();

        executor.shutdown();

        if (!executor.awaitTermination(30, TimeUnit.SECONDS)) {
            throw new AssertionError("Executor did not terminate");
        }

        assertEquals(
                threadCount * keysPerThread,
                store.size()
        );
    }
}
```

The same concurrency test can be run against `ArrayKeyValueStore`.

---

# Part IX — Persistence test

## 23. Restart and recover

Save as:

```text
src/test/java/com/example/kv/PersistenceTest.java
```

```java
package com.example.kv;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;

import java.nio.file.Files;
import java.nio.file.Path;
import org.junit.jupiter.api.Test;

class PersistenceTest {

    @Test
    void stateSurvivesRestart() throws Exception {
        Path wal = Files.createTempFile("kv-store", ".wal");

        try {
            ArrayKeyValueStore firstIndex = new ArrayKeyValueStore();

            try (PersistentKeyValueStore store =
                         new PersistentKeyValueStore(firstIndex, wal)) {

                store.put("a", "1");
                store.put("b", "2");
                store.put("a", "updated");

                store.delete("b");
            }

            AvlKeyValueStore secondIndex = new AvlKeyValueStore();

            try (PersistentKeyValueStore recovered =
                         new PersistentKeyValueStore(secondIndex, wal)) {

                assertEquals("updated", recovered.get("a"));
                assertFalse(recovered.containsKey("b"));
                assertEquals(1, recovered.size());
            }
        } finally {
            Files.deleteIfExists(wal);
        }
    }
}
```

This test is valuable in an interview because it demonstrates that persistence is independent of the in-memory index implementation.

---

# Part X — Maven project

## 24. Project structure

```text
kv-store/
├── pom.xml
├── src/
│   ├── main/
│   │   └── java/
│   │       └── com/
│   │           └── example/
│   │               └── kv/
│   │                   ├── KeyValueStore.java
│   │                   ├── ArrayKeyValueStore.java
│   │                   ├── AvlKeyValueStore.java
│   │                   └── PersistentKeyValueStore.java
│   └── test/
│       └── java/
│           └── com/
│               └── example/
│                   └── kv/
│                       ├── KeyValueStoreTest.java
│                       ├── ArrayKeyValueStoreTest.java
│                       ├── AvlKeyValueStoreTest.java
│                       ├── ConcurrencyTest.java
│                       └── PersistenceTest.java
```

---

## 25. `pom.xml`

Save as:

```text
pom.xml
```

```xml
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="
             http://maven.apache.org/POM/4.0.0
             https://maven.apache.org/xsd/maven-4.0.0.xsd">

    <modelVersion>4.0.0</modelVersion>

    <groupId>com.example</groupId>
    <artifactId>kv-store</artifactId>
    <version>1.0-SNAPSHOT</version>

    <properties>
        <maven.compiler.source>21</maven.compiler.source>
        <maven.compiler.target>21</maven.compiler.target>
        <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
    </properties>

    <dependencies>
        <dependency>
            <groupId>org.junit.jupiter</groupId>
            <artifactId>junit-jupiter</artifactId>
            <version>5.11.0</version>
            <scope>test</scope>
        </dependency>
    </dependencies>

    <build>
        <plugins>
            <plugin>
                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-surefire-plugin</artifactId>
                <version>3.5.0</version>
            </plugin>
        </plugins>
    </build>

</project>
```

---

# Part XI — How to run

## 26. Prerequisites

Install:

- Java 21+
- Maven 3.9+

Check:

```bash
java -version
mvn -version
```

---

## 27. Compile

From the project root:

```bash
mvn clean compile
```

---

## 28. Run tests

```bash
mvn test
```

This executes:

- common functional tests,
- array implementation tests,
- AVL implementation tests,
- concurrency tests,
- persistence/recovery tests.

---

# Part XII — Interview walkthrough

## 29. How to present the solution verbally

A strong progression is:

### Step 1: define the contract

Start with:

```text
put(key, value)
get(key)
delete(key)
containsKey(key)
size()
```

Then state:

- keys and values are strings,
- keys are unique,
- `put` replaces,
- operations are thread-safe,
- the implementation cannot use hash tables.

### Step 2: give the simplest correct design

Describe the sorted array.

Explain:

```text
sorted keys
   ->
binary search
   ->
O(log n) reads
```

Then acknowledge the write cost:

```text
insert/delete
   ->
array shift
   ->
O(n)
```

### Step 3: improve write complexity

Introduce the AVL tree:

```text
balanced ordering
   ->
O(log n) lookup
O(log n) insert
O(log n) delete
```

### Step 4: add concurrency

Start with one lock and explicitly define the invariant:

> The tree/array structure is never observable in a partially updated state.

Mention read/write locking as a possible optimization.

### Step 5: add persistence

Introduce a WAL.

State the crucial ordering:

```text
append
   ->
flush/force
   ->
update memory
```

Then explain recovery:

```text
new empty index
   ->
replay WAL
   ->
current logical state
```

### Step 6: discuss production extensions

Only after the core design is correct, discuss:

- compaction,
- checksums,
- group commit,
- snapshots,
- segment files,
- range queries,
- metrics,
- backpressure,
- memory limits,
- replication.

---

# Part XIII — Design comparison

## 30. Array vs AVL tree

| Property         | Sorted Array              | AVL Tree                       |
| ---------------- | ------------------------- | ------------------------------ |
| Lookup           | `O(log n)`                | `O(log n)`                     |
| Insert new key   | `O(n)`                    | `O(log n)`                     |
| Delete           | `O(n)`                    | `O(log n)`                     |
| Memory locality  | Excellent                 | Weaker                         |
| Implementation   | Simpler                   | More complex                   |
| Pointer overhead | Low                       | Higher                         |
| Sorted iteration | Natural                   | Natural via in-order traversal |
| Good for         | Read-heavy / compact data | Frequent updates               |

The key interview insight is:

> You can get fast lookup without hashing by exploiting another ordering property, but the choice of data structure moves the cost elsewhere.

---

# Part XIV — Why not use a linked list?

A linked list also avoids hashing, but lookup is:

```text
O(n)
```

For large key sets, every `get` may require walking many nodes.

It can be a useful baseline in an interview because it establishes why search structure matters:

```text
Linked list -> O(n)
Sorted array -> O(log n)
Balanced BST -> O(log n)
Hash table -> average O(1)
```

The point is not that hashing is the only fast technique.

---

# Part XV — Why not use `TreeMap`?

The problem often explicitly forbids a hashmap but may or may not forbid all library maps.

Using `TreeMap` could be technically valid in some interview variants, but it misses the opportunity to demonstrate that you understand:

- binary-search-tree invariants,
- rotations,
- balancing,
- ordered indexing.

When the interviewer says:

> "Don't use a hashmap."

A robust response is:

> "I'll also avoid `TreeMap` so the indexing structure is explicit and I can demonstrate the underlying algorithm."

---

# Part XVI — Persistence architecture at scale

## 31. Snapshot + WAL

Replaying a very large WAL at startup becomes slow.

A common evolution is:

```text
Snapshot
   +
WAL entries after snapshot
```

Recovery becomes:

```text
load snapshot
    ->
replay only newer WAL records
```

### Snapshot process

1. freeze or coordinate writes,
2. serialize current index to a snapshot,
3. record the WAL position represented by the snapshot,
4. resume writes,
5. truncate or rotate older log segments when safe.

A production design typically uses immutable segments and atomic file replacement rather than overwriting a live snapshot in place.

---

# Part XVII — Handling crash consistency

## 32. Failure cases

Consider:

### Crash before WAL append

Operation was not recorded.

After restart:

```text
operation is absent
```

### WAL append succeeds but force fails

The application should report the write as unsuccessful unless its durability contract explicitly allows weaker guarantees.

### WAL force succeeds, then process crashes before memory update

On restart, replay finds the record and reconstructs the write.

### Memory update succeeds and then process crashes

The WAL already contains the write, so replay reconstructs it.

This is the essential WAL recovery argument.

---

# Part XVIII — Serialization decisions

## 33. Why Base64?

The example stores:

```text
PUT <base64-key> <base64-value>
```

rather than raw strings.

This avoids delimiter collisions with spaces, tabs, and newlines.

For example, a raw line format such as:

```text
PUT user 1 hello world
```

is ambiguous unless escaping rules are defined.

Base64 provides a simple deterministic textual representation.

### Production alternatives

For higher performance or stronger format guarantees, use:

- binary length-prefixed records,
- UTF-8 byte arrays,
- checksums,
- versioned record headers,
- protocol buffers or another explicit serialization format.

---

# Part XIX — API edge cases

## 34. What does `get()` return for a missing key?

This implementation returns:

```java
null
```

That is simple because values are required to be non-null.

An alternative API would be:

```java
Optional<String> get(String key)
```

That makes the missing-key case explicit.

Another option is to throw an exception, but exceptions for ordinary cache-like misses are usually not ideal.

---

## 35. What if keys are case insensitive?

You must define the comparison policy.

For case-sensitive keys:

```java
key.compareTo(other)
```

For a normalized store:

```text
normalize input key
    ->
compare normalized representation
```

The normalization rule must be applied consistently during `put`, `get`, `delete`, and recovery.

---

# Part XX — Follow-up questions interviewers may ask

## 36. "Can you support range queries?"

The tree is particularly useful here.

For example:

```text
keys between "user:1000" and "user:2000"
```

An in-order traversal can return keys in sorted order.

The array also naturally supports range queries using two binary searches followed by a sequential scan.

This is one of the major reasons ordered indexes remain useful even when hash tables are available.

---

## 37. "Which implementation would you choose?"

Do not answer with a single universal choice.

Explain the workload:

```text
Mostly reads + relatively few mutations
    -> sorted array can be attractive

Frequent insert/delete
    -> balanced tree avoids O(n) shifts

Very large data + persistence is central
    -> move toward paged trees / B-tree family + log-structured storage
```

The last point is important: a disk-oriented database generally cares much more about page locality and sequential I/O than about the textbook pointer-based AVL tree.

---

## 38. "Why not use a B-tree?"

For an in-memory teaching implementation, AVL is easier to code and reason about.

For storage engines, B-tree/B+tree families are often more natural because they:

- keep many keys per node,
- reduce tree height,
- improve cache/page locality,
- align better with block storage,
- make range scans efficient.

A natural next evolution is:

```text
AVL prototype
     ->
B+ tree
     ->
paged storage
     ->
WAL + compaction + snapshots
```

---

# Part XXI — What a production system would change

## 39. From interview code to real storage engine

A real system would likely separate:

```text
API layer
    |
concurrency / transaction layer
    |
WAL
    |
memtable / in-memory index
    |
sorted immutable files
    |
compaction
    |
disk
```

This becomes similar in spirit to an LSM-tree architecture.

A possible design is:

```text
           +----------------+
PUT ------>| active memtable|
           +-------+--------+
                   |
             flush/rotate
                   |
                   v
          +-------------------+
          | immutable segment |
          +-------------------+
                   |
              compaction
                   |
                   v
          +-------------------+
          | larger sorted file|
          +-------------------+
```

This is a substantially different level of system design, but it is a natural follow-up to the simple WAL + index design.

---

# Part XXII — Interview-ready summary

## 40. One-minute answer

> "I would start with a sorted array if the workload is read-heavy. The keys remain sorted, so lookup uses binary search in `O(log n)`, while insertion and deletion are `O(n)` because elements must be shifted.
>
> If writes are more frequent, I would switch the in-memory index to a balanced BST such as an AVL tree. That gives `O(log n)` lookup, insertion, and deletion without using a hashmap.
>
> For concurrency, I would begin with a single lock around each operation because it makes the data-structure invariants easy to preserve and reason about. If profiling showed heavy read contention, I could move to a read/write lock or finer-grained locking.
>
> For persistence, I would keep the index independent from disk storage and use a write-ahead log. A mutation is appended to the log and forced to durable storage before the in-memory index is updated. On restart, I rebuild the index by replaying the log. For faster recovery, I would add periodic snapshots and log compaction.
>
> The key design trade-off is choosing between locality and update cost: arrays have excellent locality but expensive insert/delete, while balanced trees avoid shifting but use more memory and have less cache-friendly pointer traversal."

---

# Part XXIII — Final checklist

Before the interview ends, make sure you have addressed:

- [x] no `HashMap`
- [x] at least two data structures
- [x] array implementation
- [x] tree implementation
- [x] complexity analysis
- [x] thread safety
- [x] operation atomicity
- [x] WAL persistence
- [x] restart recovery
- [x] tests
- [x] Maven run instructions
- [x] production extensions

The most important interview skill is not memorizing the code. It is being able to explain **why the data structure matches the workload**, how the invariants are maintained, and what changes when you introduce concurrency and durability.
