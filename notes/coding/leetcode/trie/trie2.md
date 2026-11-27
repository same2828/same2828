- [Comprehensive Guide to Trie for LeetCode Problems in Java](#comprehensive-guide-to-trie-for-leetcode-problems-in-java)
- [1. What Is a Trie?](#1-what-is-a-trie)
- [2. Why Use a Trie?](#2-why-use-a-trie)
- [3. Trie Complexity](#3-trie-complexity)
- [4. Trie Node Design Choices](#4-trie-node-design-choices)
  - [4.1 Fixed Array Children](#41-fixed-array-children)
  - [4.2 HashMap Children](#42-hashmap-children)
- [5. Basic Trie Template: LeetCode 208, Implement Trie Prefix Tree](#5-basic-trie-template-leetcode-208-implement-trie-prefix-tree)
  - [Problem Idea](#problem-idea)
  - [Java Solution](#java-solution)
  - [Complexity](#complexity)
- [6. Advanced Reusable Trie With Counts and Erase](#6-advanced-reusable-trie-with-counts-and-erase)
- [7. LeetCode 211: Add and Search Word](#7-leetcode-211-add-and-search-word)
  - [Problem Idea](#problem-idea-1)
  - [Why Trie?](#why-trie)
  - [Java Solution](#java-solution-1)
  - [Complexity](#complexity-1)
- [8. LeetCode 212: Word Search II](#8-leetcode-212-word-search-ii)
  - [Problem Idea](#problem-idea-2)
  - [Why Trie?](#why-trie-1)
  - [Java Solution](#java-solution-2)
  - [Explanation of Important Details](#explanation-of-important-details)
    - [1. Store the full word at the terminal node](#1-store-the-full-word-at-the-terminal-node)
    - [2. Set `word = null` after adding](#2-set-word--null-after-adding)
    - [3. Use `#` to mark visited cells](#3-use--to-mark-visited-cells)
    - [4. Prune useless trie nodes](#4-prune-useless-trie-nodes)
  - [Complexity](#complexity-2)
- [9. LeetCode 648: Replace Words](#9-leetcode-648-replace-words)
  - [Problem Idea](#problem-idea-3)
  - [Why Trie?](#why-trie-2)
  - [Java Solution](#java-solution-3)
  - [Complexity](#complexity-3)
- [10. LeetCode 677: Map Sum Pairs](#10-leetcode-677-map-sum-pairs)
  - [Problem Idea](#problem-idea-4)
  - [Why Trie?](#why-trie-3)
  - [Important Detail](#important-detail)
  - [Java Solution](#java-solution-4)
  - [Complexity](#complexity-4)
- [11. LeetCode 421: Maximum XOR of Two Numbers in an Array](#11-leetcode-421-maximum-xor-of-two-numbers-in-an-array)
  - [Problem Idea](#problem-idea-5)
  - [Why Binary Trie?](#why-binary-trie)
  - [Java Solution](#java-solution-5)
  - [Complexity](#complexity-5)
- [12. Trie Pattern Recognition Cheat Sheet](#12-trie-pattern-recognition-cheat-sheet)
- [13. Common Trie Mistakes](#13-common-trie-mistakes)
  - [Mistake 1: Forgetting to Mark Word End](#mistake-1-forgetting-to-mark-word-end)
  - [Mistake 2: Confusing Prefix With Word](#mistake-2-confusing-prefix-with-word)
  - [Mistake 3: Assuming Lowercase Letters](#mistake-3-assuming-lowercase-letters)
  - [Mistake 4: Not Handling Duplicate Words](#mistake-4-not-handling-duplicate-words)
  - [Mistake 5: Not Restoring Board State](#mistake-5-not-restoring-board-state)
  - [Mistake 6: Not Pruning in Word Search II](#mistake-6-not-pruning-in-word-search-ii)
  - [Mistake 7: Using Trie When HashSet Is Enough](#mistake-7-using-trie-when-hashset-is-enough)
- [14. Important Trie Variations](#14-important-trie-variations)
  - [14.1 Reverse Trie](#141-reverse-trie)
  - [14.2 Binary Trie](#142-binary-trie)
  - [14.3 Trie With Aggregated Values](#143-trie-with-aggregated-values)
  - [14.4 Trie With Sorted Suggestions](#144-trie-with-sorted-suggestions)
- [15. More LeetCode Trie Problems to Practice](#15-more-leetcode-trie-problems-to-practice)
  - [Easy](#easy)
  - [Medium](#medium)
  - [Hard](#hard)
- [16. How to Decide If Trie Is Optimal](#16-how-to-decide-if-trie-is-optimal)
  - [Question 1: Do I need prefix operations?](#question-1-do-i-need-prefix-operations)
  - [Question 2: Am I searching many dictionary words over the same text/board?](#question-2-am-i-searching-many-dictionary-words-over-the-same-textboard)
  - [Question 3: Do I need to process characters bit by bit?](#question-3-do-i-need-to-process-characters-bit-by-bit)
  - [Question 4: Do I only need exact lookup?](#question-4-do-i-only-need-exact-lookup)
- [17. Final Trie Mental Model](#17-final-trie-mental-model)
- [18. Short Summary](#18-short-summary)

# Comprehensive Guide to Trie for LeetCode Problems in Java

This guide is written for LeetCode-style problem solving. It includes:

- Core trie concepts
- When to use a trie
- Reusable Java trie templates
- Common LeetCode trie patterns
- Full Java solutions for frequently asked trie problems
- Complexity analysis
- Common mistakes and practice problems

The code blocks are LeetCode-ready. Each block is intended to be pasted independently into the LeetCode editor for the corresponding problem.

---

# 1. What Is a Trie?

A **trie**, also called a **prefix tree**, is a tree-like data structure used to store strings, where each node represents a prefix.

For example, if we insert:

```text
cat
car
card
```

The trie conceptually looks like:

```text
        root
         |
         c
         |
         a
       /   \
      t     r
      |     |
     end    d
            |
           end
```

Each edge represents a character. A node marks whether a complete word ends there.

---

# 2. Why Use a Trie?

A trie is especially useful when you need to work with **prefixes**.

Common trie signals in LeetCode:

- Search whether a word exists.
- Search whether any word starts with a prefix.
- Autocomplete / suggestions.
- Replace words with their shortest root prefix.
- Search many dictionary words in a character board.
- Count or sum values by prefix.
- Wildcard matching.
- Maximum XOR using binary tries.
- Streaming suffix matching.

If the problem says anything like:

> prefix, dictionary, word search, autocomplete, root word, starts with, suffix, maximum XOR

consider a trie.

---

# 3. Trie Complexity

Assume a word has length `L`.

| Operation     | Time Complexity                   |
| ------------- | --------------------------------- |
| Insert word   | `O(L)`                            |
| Search word   | `O(L)`                            |
| Prefix search | `O(P)` where `P` is prefix length |
| Delete word   | `O(L)`                            |
| Count prefix  | `O(P)`                            |

Space complexity:

```text
O(number of inserted characters * alphabet size)
```

For lowercase English letters using an array:

```java
TrieNode[] children = new TrieNode[26];
```

Space can be large, but operations are very fast and simple.

---

# 4. Trie Node Design Choices

## 4.1 Fixed Array Children

Best when alphabet is small and known, for example lowercase English letters.

```java
TrieNode[] children = new TrieNode[26];
```

Pros:

- Fast
- Simple
- Good for LeetCode lowercase problems

Cons:

- Wastes memory if alphabet is large
- Only works for fixed character set

## 4.2 HashMap Children

Best when characters are arbitrary or sparse.

```java
Map<Character, TrieNode> children = new HashMap<>();
```

Pros:

- Flexible
- Works for Unicode, digits, symbols

Cons:

- More overhead
- Slower than array access

Most LeetCode trie problems use lowercase English letters, so the array-based approach is common.

---

# 5. Basic Trie Template: LeetCode 208, Implement Trie Prefix Tree

This is the most fundamental trie problem.

## Problem Idea

Implement:

```java
void insert(String word)
boolean search(String word)
boolean startsWith(String prefix)
```

## Java Solution

```java
class Trie {

    private static class TrieNode {
        TrieNode[] children = new TrieNode[26];
        boolean isEnd;
    }

    private final TrieNode root;

    public Trie() {
        root = new TrieNode();
    }

    public void insert(String word) {
        TrieNode cur = root;

        for (int i = 0; i < word.length(); i++) {
            int index = word.charAt(i) - 'a';

            if (cur.children[index] == null) {
                cur.children[index] = new TrieNode();
            }

            cur = cur.children[index];
        }

        cur.isEnd = true;
    }

    public boolean search(String word) {
        TrieNode node = find(word);
        return node != null && node.isEnd;
    }

    public boolean startsWith(String prefix) {
        return find(prefix) != null;
    }

    private TrieNode find(String s) {
        TrieNode cur = root;

        for (int i = 0; i < s.length(); i++) {
            int index = s.charAt(i) - 'a';

            if (cur.children[index] == null) {
                return null;
            }

            cur = cur.children[index];
        }

        return cur;
    }
}
```

## Complexity

Let:

- `L` = word length
- `P` = prefix length

| Operation  | Time   |
| ---------- | ------ |
| insert     | `O(L)` |
| search     | `O(L)` |
| startsWith | `O(P)` |

Space:

```text
O(total inserted characters * 26)
```

---

# 6. Advanced Reusable Trie With Counts and Erase

This is useful for problems such as:

- LeetCode 1804: Implement Trie II
- Count words with a given prefix
- Count words exactly equal to a word
- Erase words

This template stores:

- `wordCount`: how many times a word appears
- `prefixCount`: how many words pass through this node

```java
class TrieWithCounts {

    private static class Node {
        Node[] children = new Node[26];
        int wordCount;
        int prefixCount;
    }

    private final Node root;

    public TrieWithCounts() {
        root = new Node();
    }

    public void insert(String word) {
        Node cur = root;
        cur.prefixCount++;

        for (int i = 0; i < word.length(); i++) {
            int index = word.charAt(i) - 'a';

            if (cur.children[index] == null) {
                cur.children[index] = new Node();
            }

            cur = cur.children[index];
            cur.prefixCount++;
        }

        cur.wordCount++;
    }

    public boolean search(String word) {
        Node node = traverse(word);
        return node != null && node.wordCount > 0;
    }

    public boolean startsWith(String prefix) {
        Node node = traverse(prefix);
        return node != null && node.prefixCount > 0;
    }

    public int countWordsEqualTo(String word) {
        Node node = traverse(word);
        return node == null ? 0 : node.wordCount;
    }

    public int countWordsStartingWith(String prefix) {
        Node node = traverse(prefix);
        return node == null ? 0 : node.prefixCount;
    }

    public void erase(String word) {
        Node node = traverse(word);

        if (node == null || node.wordCount == 0) {
            return;
        }

        Node cur = root;
        cur.prefixCount--;

        for (int i = 0; i < word.length(); i++) {
            int index = word.charAt(i) - 'a';
            cur = cur.children[index];
            cur.prefixCount--;
        }

        cur.wordCount--;
    }

    private Node traverse(String s) {
        Node cur = root;

        for (int i = 0; i < s.length(); i++) {
            int index = s.charAt(i) - 'a';

            if (cur.children[index] == null) {
                return null;
            }

            cur = cur.children[index];
        }

        return cur;
    }
}
```

Note:

This version does not physically delete unused nodes. It only decreases counts. That is usually enough for LeetCode.

---

# 7. LeetCode 211: Add and Search Word

This is a classic trie + DFS problem.

## Problem Idea

Support:

```java
void addWord(String word)
boolean search(String word)
```

The search word may contain dots:

```text
"." can match any single character.
```

Example:

```text
addWord("bad")
addWord("dad")
addWord("mad")

search("pad") -> false
search("bad") -> true
search(".ad") -> true
search("b..") -> true
```

## Why Trie?

We need to search dictionary words with wildcards. A trie lets us explore only valid prefixes.

## Java Solution

```java
class WordDictionary {

    private static class TrieNode {
        TrieNode[] children = new TrieNode[26];
        boolean isEnd;
    }

    private final TrieNode root;

    public WordDictionary() {
        root = new TrieNode();
    }

    public void addWord(String word) {
        TrieNode cur = root;

        for (int i = 0; i < word.length(); i++) {
            int index = word.charAt(i) - 'a';

            if (cur.children[index] == null) {
                cur.children[index] = new TrieNode();
            }

            cur = cur.children[index];
        }

        cur.isEnd = true;
    }

    public boolean search(String word) {
        return dfs(word, 0, root);
    }

    private boolean dfs(String word, int index, TrieNode node) {
        if (node == null) {
            return false;
        }

        if (index == word.length()) {
            return node.isEnd;
        }

        char c = word.charAt(index);

        if (c != '.') {
            int childIndex = c - 'a';
            return dfs(word, index + 1, node.children[childIndex]);
        }

        for (TrieNode child : node.children) {
            if (child != null && dfs(word, index + 1, child)) {
                return true;
            }
        }

        return false;
    }
}
```

## Complexity

Insert:

```text
O(L)
```

Search:

Worst-case with many dots:

```text
O(number of nodes visited)
```

In the worst case, this can branch heavily, but the trie still prunes impossible prefixes.

---

# 8. LeetCode 212: Word Search II

This is one of the most important trie problems.

## Problem Idea

Given an `m x n` board of characters and a list of words, return all words that exist in the board.

Each word must be formed by sequentially adjacent cells.

## Why Trie?

A naive approach would check every word separately using backtracking. That is too slow.

Instead:

1. Insert all target words into a trie.
2. DFS through the board.
3. Follow only paths that match trie prefixes.
4. Stop exploring when no trie prefix matches.

This prunes huge parts of the search space.

## Java Solution

```java
import java.util.*;

class Solution {

    private static class TrieNode {
        TrieNode[] children = new TrieNode[26];
        String word;
        int childCount;
    }

    private TrieNode root;

    private static final int[][] DIRS = {
        {1, 0},
        {-1, 0},
        {0, 1},
        {0, -1}
    };

    public List<String> findWords(char[][] board, String[] words) {
        List<String> result = new ArrayList<>();

        if (board == null || board.length == 0 || board[0].length == 0) {
            return result;
        }

        if (words == null || words.length == 0) {
            return result;
        }

        root = new TrieNode();

        for (String word : words) {
            if (word != null && !word.isEmpty()) {
                insert(word);
            }
        }

        int rows = board.length;
        int cols = board[0].length;

        for (int r = 0; r < rows; r++) {
            for (int c = 0; c < cols; c++) {
                dfs(board, r, c, root, result);
            }
        }

        return result;
    }

    private void insert(String word) {
        TrieNode cur = root;

        for (int i = 0; i < word.length(); i++) {
            int index = word.charAt(i) - 'a';

            if (cur.children[index] == null) {
                cur.children[index] = new TrieNode();
                cur.childCount++;
            }

            cur = cur.children[index];
        }

        cur.word = word;
    }

    private void dfs(
        char[][] board,
        int r,
        int c,
        TrieNode parent,
        List<String> result
    ) {
        char ch = board[r][c];

        if (ch == '#') {
            return;
        }

        int index = ch - 'a';
        TrieNode next = parent.children[index];

        if (next == null) {
            return;
        }

        board[r][c] = '#';

        if (next.word != null) {
            result.add(next.word);

            // Avoid adding the same word multiple times.
            next.word = null;
        }

        int rows = board.length;
        int cols = board[0].length;

        for (int[] dir : DIRS) {
            int nr = r + dir[0];
            int nc = c + dir[1];

            if (
                nr >= 0 &&
                nr < rows &&
                nc >= 0 &&
                nc < cols &&
                board[nr][nc] != '#'
            ) {
                dfs(board, nr, nc, next, result);
            }
        }

        board[r][c] = ch;

        // Prune trie nodes that are no longer useful.
        if (next.word == null && next.childCount == 0) {
            parent.children[index] = null;
            parent.childCount--;
        }
    }
}
```

## Explanation of Important Details

### 1. Store the full word at the terminal node

```java
String word;
```

When DFS reaches a terminal node, we can immediately add the found word.

### 2. Set `word = null` after adding

This prevents duplicate answers if the same word can be formed in multiple ways.

### 3. Use `#` to mark visited cells

This avoids using the same board cell twice in one word path.

### 4. Prune useless trie nodes

If a trie node has:

- no word
- no children

then it can never help us find another word, so we remove it from its parent.

This greatly improves performance.

## Complexity

Let:

- `M` = rows
- `N` = columns
- `W` = number of words
- `L` = average word length

Trie construction:

```text
O(total characters in words)
```

Board DFS:

Hard to express exactly, but trie pruning avoids exploring invalid prefixes.

Without trie pruning, board backtracking can be very expensive. The trie makes this solution efficient enough for LeetCode.

---

# 9. LeetCode 648: Replace Words

## Problem Idea

Given a dictionary of roots and a sentence, replace every word in the sentence with the shortest root prefix if it exists.

Example:

```text
dictionary = ["cat", "bat", "rat"]
sentence = "the cattle was rattled by the battery"

Output:
"the cat was rat by the bat"
```

## Why Trie?

For each word, we need the shortest dictionary prefix.

A trie lets us stop at the first terminal node.

## Java Solution

```java
import java.util.*;

class Solution {

    private static class TrieNode {
        TrieNode[] children = new TrieNode[26];
        String rootWord;
    }

    public String replaceWords(List<String> dictionary, String sentence) {
        if (sentence == null || sentence.isEmpty()) {
            return "";
        }

        TrieNode root = new TrieNode();

        if (dictionary != null) {
            for (String word : dictionary) {
                if (word != null && !word.isEmpty()) {
                    insert(root, word);
                }
            }
        }

        String[] words = sentence.split(" ");
        StringBuilder sb = new StringBuilder();

        for (String word : words) {
            if (sb.length() > 0) {
                sb.append(' ');
            }

            String replacement = findShortestRoot(root, word);

            if (replacement != null) {
                sb.append(replacement);
            } else {
                sb.append(word);
            }
        }

        return sb.toString();
    }

    private void insert(TrieNode root, String word) {
        TrieNode cur = root;

        for (int i = 0; i < word.length(); i++) {
            // If a shorter root already exists, no need to store longer root.
            if (cur.rootWord != null) {
                return;
            }

            int index = word.charAt(i) - 'a';

            if (cur.children[index] == null) {
                cur.children[index] = new TrieNode();
            }

            cur = cur.children[index];
        }

        if (cur.rootWord == null) {
            cur.rootWord = word;
        }
    }

    private String findShortestRoot(TrieNode root, String word) {
        TrieNode cur = root;

        for (int i = 0; i < word.length(); i++) {
            int index = word.charAt(i) - 'a';

            if (cur.children[index] == null) {
                return null;
            }

            cur = cur.children[index];

            if (cur.rootWord != null) {
                return cur.rootWord;
            }
        }

        return null;
    }
}
```

## Complexity

Let:

- `R` = total characters in dictionary roots
- `S` = total characters in sentence words

Time:

```text
O(R + S)
```

Space:

```text
O(R)
```

---

# 10. LeetCode 677: Map Sum Pairs

## Problem Idea

Implement:

```java
void insert(String key, int val)
int sum(String prefix)
```

`sum(prefix)` returns the sum of values of all keys that start with `prefix`.

Example:

```text
insert("apple", 3)
sum("ap") -> 3

insert("app", 2)
sum("ap") -> 5
```

## Why Trie?

We need prefix sums. Each trie node can store the sum of all keys passing through that prefix.

## Important Detail

If a key is inserted again, we should not add the full value again. We should add only the difference.

Example:

```text
insert("apple", 3)
insert("apple", 5)
```

The delta is:

```text
5 - 3 = 2
```

So we add `2` along the trie path.

## Java Solution

```java
import java.util.*;

class MapSum {

    private static class TrieNode {
        TrieNode[] children = new TrieNode[26];
        int sum;
    }

    private final TrieNode root;
    private final Map<String, Integer> values;

    public MapSum() {
        root = new TrieNode();
        values = new HashMap<>();
    }

    public void insert(String key, int val) {
        int delta = val - values.getOrDefault(key, 0);
        values.put(key, val);

        if (delta == 0) {
            return;
        }

        TrieNode cur = root;
        cur.sum += delta;

        for (int i = 0; i < key.length(); i++) {
            int index = key.charAt(i) - 'a';

            if (cur.children[index] == null) {
                cur.children[index] = new TrieNode();
            }

            cur = cur.children[index];
            cur.sum += delta;
        }
    }

    public int sum(String prefix) {
        TrieNode cur = root;

        for (int i = 0; i < prefix.length(); i++) {
            int index = prefix.charAt(i) - 'a';

            if (cur.children[index] == null) {
                return 0;
            }

            cur = cur.children[index];
        }

        return cur.sum;
    }
}
```

## Complexity

Insert:

```text
O(key length)
```

Sum:

```text
O(prefix length)
```

Space:

```text
O(total key characters)
```

---

# 11. LeetCode 421: Maximum XOR of Two Numbers in an Array

This is a different kind of trie: a **binary trie**.

## Problem Idea

Given an integer array `nums`, return the maximum XOR value of any two elements.

Example:

```text
nums = [3, 10, 5, 25, 2, 8]

Output:
28

Explanation:
25 XOR 5 = 28
```

## Why Binary Trie?

Each number can be represented as a sequence of bits.

We insert all numbers into a binary trie:

```text
child[0] means next bit is 0
child[1] means next bit is 1
```

For each number, we greedily try to choose the opposite bit at every position to maximize XOR.

If current bit is `0`, we prefer path `1`.

If current bit is `1`, we prefer path `0`.

## Java Solution

```java
class Solution {

    private static class BitTrieNode {
        BitTrieNode[] children = new BitTrieNode[2];
    }

    private static final int HIGH_BIT = 31;

    public int findMaximumXOR(int[] nums) {
        if (nums == null || nums.length == 0) {
            return 0;
        }

        BitTrieNode root = new BitTrieNode();

        for (int num : nums) {
            insert(root, num);
        }

        long answer = 0;

        for (int num : nums) {
            answer = Math.max(answer, bestXor(root, num));
        }

        return (int) answer;
    }

    private void insert(BitTrieNode root, int num) {
        BitTrieNode cur = root;

        for (int i = HIGH_BIT; i >= 0; i--) {
            int bit = (num >>> i) & 1;

            if (cur.children[bit] == null) {
                cur.children[bit] = new BitTrieNode();
            }

            cur = cur.children[bit];
        }
    }

    private long bestXor(BitTrieNode root, int num) {
        BitTrieNode cur = root;
        long xor = 0;

        for (int i = HIGH_BIT; i >= 0; i--) {
            int bit = (num >>> i) & 1;
            int desired = 1 - bit;

            if (cur.children[desired] != null) {
                xor |= (1L << i);
                cur = cur.children[desired];
            } else {
                cur = cur.children[bit];

                if (cur == null) {
                    break;
                }
            }
        }

        return xor;
    }
}
```

## Complexity

Let:

- `N = nums.length`
- `B = 32` bits

Time:

```text
O(N * B)
```

Space:

```text
O(N * B)
```

Since `B = 32`, this is effectively linear.

---

# 12. Trie Pattern Recognition Cheat Sheet

| Problem Type                | Trie Clue                 | What to Store in Trie Node   | Example Problems |
| --------------------------- | ------------------------- | ---------------------------- | ---------------- |
| Prefix existence            | `startsWith`              | `boolean isEnd`              | LC 208           |
| Counting prefixes           | count words with prefix   | `int prefixCount`            | LC 1804          |
| Wildcard search             | `.` matches any character | children + DFS               | LC 211           |
| Board word search           | many words on board       | terminal `String word`       | LC 212           |
| Shortest prefix replacement | replace word by root      | terminal root string         | LC 648           |
| Prefix sum                  | sum values by prefix      | `int sum`                    | LC 677           |
| Maximum XOR                 | maximize bitwise XOR      | binary children `[0]`, `[1]` | LC 421           |
| Suffix matching             | stream suffix query       | reversed words trie          | LC 1032          |
| Autocomplete                | top suggestions by prefix | list/priority queue at nodes | LC 1268, LC 642  |

---

# 13. Common Trie Mistakes

## Mistake 1: Forgetting to Mark Word End

```java
cur.isEnd = true;
```

Without this, `search("word")` may fail even if all characters exist.

---

## Mistake 2: Confusing Prefix With Word

Example:

```text
Inserted: "app"
search("ap") should be false
startsWith("ap") should be true
```

Use:

```java
isEnd
```

to distinguish full words from prefixes.

---

## Mistake 3: Assuming Lowercase Letters

This:

```java
int index = c - 'a';
```

only works for lowercase English letters.

If the problem allows digits, uppercase letters, or arbitrary characters, use:

```java
Map<Character, TrieNode> children
```

or choose an appropriate array size.

---

## Mistake 4: Not Handling Duplicate Words

In board search problems, the same word may be found through multiple paths.

Common fix:

```java
if (node.word != null) {
    result.add(node.word);
    node.word = null;
}
```

---

## Mistake 5: Not Restoring Board State

In DFS board problems, always restore:

```java
board[r][c] = '#';
...
board[r][c] = originalChar;
```

Otherwise later paths incorrectly think cells are still visited.

---

## Mistake 6: Not Pruning in Word Search II

LeetCode 212 can become slow without pruning.

A simple pruning rule:

```java
if (node.word == null && node.childCount == 0) {
    remove node from parent;
}
```

This removes trie paths that cannot produce more answers.

---

## Mistake 7: Using Trie When HashSet Is Enough

If you only need exact word lookup and never need prefixes, a `HashSet` is usually simpler and more memory-efficient.

Use trie when you need:

- prefix search
- prefix counts
- prefix replacement
- prefix-aware DFS
- bitwise trie techniques

---

# 14. Important Trie Variations

## 14.1 Reverse Trie

Used for suffix matching.

Example:

- LeetCode 1032: Stream of Characters

Insert reversed words.

Then query the stream suffix by traversing backward.

---

## 14.2 Binary Trie

Used for bit manipulation problems.

Example:

- LeetCode 421: Maximum XOR of Two Numbers in an Array
- LeetCode 1707: Maximum XOR With an Element From Array

Each node has two children:

```java
Node[] children = new Node[2];
```

---

## 14.3 Trie With Aggregated Values

Used for prefix sums, counts, maximums, minimums.

Examples:

- LC 677: Map Sum Pairs
- LC 1804: Implement Trie II

Each node can store:

```java
int count;
int sum;
int maxValue;
```

---

## 14.4 Trie With Sorted Suggestions

Used for autocomplete problems.

Each node can store:

```java
List<String> topWords;
PriorityQueue<String> heap;
```

Example:

- LC 1268: Search Suggestions System
- LC 642: Design Search Autocomplete System

---

# 15. More LeetCode Trie Problems to Practice

These are commonly asked trie-related problems:

## Easy

- 208. Implement Trie Prefix Tree
- 648. Replace Words
- 720. Longest Word in Dictionary
- 1804. Implement Trie II

## Medium

- 211. Design Add and Search Words Data Structure
- 677. Map Sum Pairs
- 676. Implement Magic Dictionary
- 1268. Search Suggestions System
- 421. Maximum XOR of Two Numbers in an Array
- 1032. Stream of Characters

## Hard

- 212. Word Search II
- 336. Palindrome Pairs
- 425. Word Squares
- 642. Design Search Autocomplete System
- 1707. Maximum XOR With an Element From Array

---

# 16. How to Decide If Trie Is Optimal

Ask yourself:

## Question 1: Do I need prefix operations?

If yes, trie is likely a good choice.

Examples:

- startsWith
- shortest root prefix
- prefix sum
- prefix count

## Question 2: Am I searching many dictionary words over the same text/board?

If yes, trie can prune invalid paths.

Example:

- Word Search II

## Question 3: Do I need to process characters bit by bit?

If yes, consider a binary trie.

Example:

- Maximum XOR

## Question 4: Do I only need exact lookup?

If yes, `HashSet` may be better.

---

# 17. Final Trie Mental Model

A trie is basically:

```text
prefixes as paths + terminal markers + optional metadata
```

The metadata depends on the problem:

| Problem Need      | Node Metadata                |
| ----------------- | ---------------------------- |
| Word exists?      | `boolean isEnd`              |
| Return full word? | `String word`                |
| Count words?      | `int wordCount`              |
| Count prefixes?   | `int prefixCount`            |
| Sum values?       | `int sum`                    |
| Maximum XOR?      | binary children `[0]`, `[1]` |
| Autocomplete?     | list of suggestions          |

Once you understand that, most trie problems become variations of the same idea.

---

# 18. Short Summary

Use a trie when a problem involves:

- prefixes
- dictionaries
- word building
- prefix counts or sums
- autocomplete
- board word search
- binary bit prefixes

The most important LeetCode trie patterns are:

1. Basic prefix tree: LC 208
2. Wildcard DFS: LC 211
3. Board search with pruning: LC 212
4. Shortest prefix replacement: LC 648
5. Prefix sums: LC 677
6. Binary trie for XOR: LC 421

Master those six patterns, and you will be well prepared for most trie-based LeetCode problems.
