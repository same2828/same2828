# Table of Contents

- [Table of Contents](#table-of-contents)
- [What Is a Trie?](#what-is-a-trie)
- [Basic Trie Node Anatomy](#basic-trie-node-anatomy)
- [Core Operations and Complexity](#core-operations-and-complexity)
- [When Should You Think "Trie"?](#when-should-you-think-trie)
- [Reusable Templates](#reusable-templates)
  - [Uppercase + Lowercase Alphabet](#uppercase--lowercase-alphabet)
  - [Lowercase Alphabet](#lowercase-alphabet)
- [Insertion Trace](#insertion-trace)
- [If you want `root.pass == total words`](#if-you-want-rootpass--total-words)
- [Why not "increment `pass` before you move" instead?](#why-not-increment-pass-before-you-move-instead)
- [LeetCode Trie Problem Map](#leetcode-trie-problem-map)
- [LeetCode 211 — Design Add and Search Words Data Structure](#leetcode-211--design-add-and-search-words-data-structure)
- [Leetcode 648 Replace Words](#leetcode-648-replace-words)

# What Is a Trie?

A `trie` (aka `prefix tree`) stores a set of strings in a rooted tree where:

- Each **edge** represents one character
- Each **path from the root** represents a prefix
- A node marks whether a complete word ends there

LeetCode's official description calls it a tree data structure "used to efficiently store and retrieve keys in a dataset of strings," with applications such as autocomplete and spellchecker.

Example storing "cat", "car", "can", "dog":

```
root
 ├── c
 │    └── a
 │         ├── t   (end: "cat")
 │         ├── r   (end: "car")
 │         └── n   (end: "can")
 └── d
      └── o
           └── g  (end: "dog")
```

"ca" is a prefix shared by three words, but it is not a complete word because the node for "ca" has no end marker.

# Basic Trie Node Anatomy

The root is usually an **empty node** that does NOT represent a character.

For lowercase English letters:

```java
class TrieNode {
  TrieNode[] next = new TrieNode[26];
  boolean isEnd;
}
```

For lowercase and uppercase English letters:

```java
class TrieNode {
  TrieNode[] next = new TrieNode[128];
  boolean isEnd;
}
```

For a more general ascii

```java
class TrieNode {
  Map<Character, TrieNode> next = new HashMap<>();
  boolean isEnd;
}
```

Bitwise trie: for problems such as "Maximum XOR of Two Numbers," each node has only two children:

```java
class TrieNode {
  TrieNode[] next = new TrieNode[2];
  boolean isEnd;
}
```

Path trie: For filesystem paths, split by `'/'` and use `Map<String, TrieNode>` instead of character-by-character edges.

```java
class TrieNode {
  Map<String, TrieNode> next = new HashMap<>();
  boolean isEnd;
}
```

# Core Operations and Complexity

Let `L` be the length of the word or prefix, and `N` the total number of characters inserted.

| Operation          | Meaning                         | Time   | Space                        |
| ------------------ | ------------------------------- | ------ | ---------------------------- |
| insert(word)       | Add a word                      | `O(L)` | ` O(L) new nodes worst-case` |
| search(word)       | Exact word exists?              | `O(L)` | ` O(1)`                      |
| startsWith(prefix) | Any word starts with prefix?    | `O(L)` | ` O(1)`                      |
| collect(prefix)    | Return all words under a prefix | `O(P ` | `+ K) O(K) output`           |
| delete(word)       | Remove a word                   | `O(L)` | ` O(1)`                      |
| Build all words    | Insert all strings              | `O(N)` | ` O(N x alphabet)`           |

The key advantage is that lookup time depends on the **length of the query**, not on the number of stored strings

# When Should You Think "Trie"?

Use a trie when the problem has one or more of these signals:

- Repeated prefix queries — autocomplete, search suggestions, prefix counting.
- Wildcard matching in a dictionary — '.' matches any character.
- Dictionary + grid / text search — use the trie to prune DFS branches.
- Lexicographic ordering by prefix — trie traversal naturally produces sorted results.
- Binary prefixes — maximum XOR, bitwise greedy decisions.
- Word decomposition — checking whether prefixes of a string are dictionary words.
- Replacing words by shortest root — first terminal node on the path wins.
- Counting words with a given prefix — store counters at nodes.

# Reusable Templates

## Uppercase + Lowercase Alphabet

```java
/**
 * Reusable trie for ASCII input (lowercase, uppercase, digits, symbols).
 * Child lookup is O(1): node.next[c] uses the raw char code (0..127).
 */
class TrieNode {
  TrieNode[] next = new TrieNode[128];
  boolean isEnd;
}

class Trie {
  private final TrieNode root = new TrieNode();

  public void insert(String word) {
    TrieNode currNode = root;
    for (int i = 0; i < word.length(); i++) {
      char ch = word.charAt(i);
      // Guard: reject non-ASCII characters explicitly.
      if (ch >= 128) {
        throw new IllegalArgumentException("Non-ASCII character in word: '" + ch + "' (code " + (int) ch + ")");
      }
      if (currNode.next[ch] == null) {
        currNode.next[ch] = new TrieNode();
      }
      currNode = currNode.next[ch];
    }
    currNode.isEnd = true;
  }

  public boolean search(String word) {
    TrieNode currNode = find(word);
    return currNode != null && currNode.isEnd;
  }

  public boolean startsWith(String prefix) {
    return find(prefix) != null;
  }

  private TrieNode find(String s) {
    TrieNode currNode = root;
    for (int i = 0; i < s.length(); i++) {
      char ch = s.charAt(i);
      if (ch >= 128)
        return null;
      if (currNode.next[ch] == null)
        return null;
      currNode = currNode.next[ch];
    }
    return currNode;
  }
}
```

```java
class CountTrieNode {
  CountTrieNode[] next = new CountTrieNode[128];
  int pass; // words whose path passes through this node
  int end; // words ending exactly here
}

class CountTrie {
  private final CountTrieNode root = new CountTrieNode();

  public void insert(String word) {
    CountTrieNode currNode = root;
    for (int i = 0; i < word.length(); i++) {
      char ch = word.charAt(i);
      if (ch >= 128) {
        throw new IllegalArgumentException("Non-ASCII character: '" + ch + "'");
      }
      if (currNode.next[ch] == null) {
        currNode.next[ch] = new CountTrieNode();
      }
      currNode = currNode.next[ch];
      currNode.pass++;
    }
    currNode.end++;
  }

  public int countWordsEqualTo(String word) {
    CountTrieNode currNode = find(word);
    return currNode == null ? 0 : currNode.end;
  }

  public int countWordsStartingWith(String prefix) {
    CountTrieNode currNode = find(prefix);
    return currNode == null ? 0 : currNode.pass;
  }

  public void erase(String word) {
    if (countWordsEqualTo(word) == 0) {
      return;
    }
    CountTrieNode currNode = root;
    for (int i = 0; i < word.length(); i++) {
      char ch = word.charAt(i);
      CountTrieNode child = currNode.next[ch];
      child.pass--;
      currNode = child;
    }
    currNode.end--;
  }

  private CountTrieNode find(String s) {
    CountTrieNode currNode = root;
    for (int i = 0; i < s.length(); i++) {
      char ch = s.charAt(i);
      if (ch >= 128 || currNode.next[ch] == null) {
        return null;
      }
      currNode = currNode.next[ch];
    }
    return currNode;
  }
}
```

## Lowercase Alphabet

```java
class TrieNode {
  TrieNode[] next = new TrieNode[26];
  boolean isEnd;
}

class Trie {
  private final TrieNode root = new TrieNode();

  public void insert(String word) {
    TrieNode currNode = root;
    for (char ch : word.toCharArray()) {
      int i = ch - 'a';
      if (currNode.next[i] == null) {
        currNode.next[i] = new TrieNode();
      }
      currNode = currNode.next[i];
    }
    currNode.isEnd = true;
  }

  public boolean search(String word) {
    TrieNode currNode = find(word);
    return currNode != null && currNode.isEnd;
  }

  public boolean startsWith(String prefix) {
    return find(prefix) != null;
  }

  private TrieNode find(String s) {
    TrieNode currNode = root;
    for (char ch : s.toCharArray()) {
      int i = ch - 'a';
      if (currNode.next[i] == null) {
        return null;
      }
      currNode = currNode.next[i];
    }
    return currNode;
  }
}
```

```java
class TrieNode {
  TrieNode[] next = new TrieNode[26];
  int pass; // number of words sharing this prefix
  int end; // number of words ending exactly here
}

class CountTrie {
  private final TrieNode root = new TrieNode();

  public void insert(String word) {
    TrieNode currNode = root;
    for (char ch : word.toCharArray()) {
      int i = ch - 'a';
      if (currNode.next[i] == null) {
        currNode.next[i] = new TrieNode();
      }
      currNode = currNode.next[i];
      currNode.pass++;
    }
    currNode.end++;
  }

  public int countWordsEqualTo(String word) {
    TrieNode currNode = root;
    for (char ch : word.toCharArray()) {
      int i = ch - 'a';
      if (currNode.next[i] == null) {
        return 0;
      }
      currNode = currNode.next[i];
    }
    return currNode.end;
  }

  public int countWordsStartingWith(String prefix) {
    TrieNode currNode = root;
    for (char ch : prefix.toCharArray()) {
      int i = ch - 'a';
      if (currNode.next[i] == null) {
        return 0;
      }
      currNode = currNode.next[i];
    }
    return currNode.pass;
  }
}
```

# Insertion Trace

Insert `apple` with the code

```java
TrieNode node = root;
for (int i = 0; i < word.length(); i++) {
  char c = word.charAt(i);
  if (node.next[c] == null) {
    node.next[c] = new TrieNode();
  }
  node = node.next[c];
  node.pass++;   // <-- increment happens on the child
}
node.end++;`
```

Step by step:

| i   | c   | after `node = node.next[c]` | `node.pass` after `++` |
| --- | --- | --------------------------- | ---------------------- |
| 0   | a   | 'a' node                    | 'a'.pass = 1           |
| 1   | p   | 1st 'p' node                | 'p'₁.pass = 1          |
| 2   | p   | 2nd 'p' node                | 'p'₂.pass = 1          |
| 3   | l   | 'l' node                    | 'l'.pass = 1           |
| 4   | e   | 'e' node                    | 'e'.pass = 1           |

Now countWordsStartingWith("a") walks root → 'a' and returns 'a'.pass = 1. Correct. The first character is fully accounted for — it's counted at the 'a' node, not at root.

Insert `"app"` next and `'a'.pass` becomes `2`, `'p'_1.pass` becomes `2`, `'p'_2.pass` becomes `2`.
`countWordsStartingWith("ap")` returns 2
`countWordsStartingWith("app")` returns 2
`countWordsEqualTo("app")` returns `'p'₂.end` = 1 ✓

The only thing actually "missed": the empty prefix

Because we never touch root.pass, we get: trie.countWordsStartingWith("") // returns 0

# If you want `root.pass == total words`

Add exactly one line — increment root once per insertion, before the loop:

```java
public void insert(String word) {
  CountTrieNode node = root;
  node.pass++; // <-- HERE: counts the empty prefix
  for (int i = 0; i < word.length(); i++) {
    char c = word.charAt(i);
    if (c >= 128) {
      throw new IllegalArgumentException("Non-ASCII: " + c);
    }
    if (node.next[c] == null) {
      node.next[c] = new CountTrieNode();
    }
    node = node.next[c];
    node.pass++;
  }
  node.end++;
}
```

You MUST mirror the same line in `erase`:

```java
public void erase(String word) {
  if (countWordsEqualTo(word) == 0) {
    return;
  }
  CountTrieNode node = root;
  node.pass--; // <-- HERE: mirror root increment
  for (int i = 0; i < word.length(); i++) {
    node = node.next[word.charAt(i)];
    node.pass--;
  }
  node.end--;
}
```

Now:

| Query                       | Result                                                              |
| --------------------------- | ------------------------------------------------------------------- |
| countWordsStartingWith("")  | total words                                                         |
| countWordsStartingWith("a") | words starting with a (unchanged — still reads 'a'.pass)            |
| countWordsEqualTo("app")    | words equal to app (unchanged — reads 'p'₂.end)                     |
| root.pass                   | equals sum of all node.end — nice invariant for erase sanity checks |

Non-empty prefix queries are unaffected because they never read root.pass — they read the pass of the node at the end of the prefix, which we were already incrementing correctly.

# Why not "increment `pass` before you move" instead?

You might wonder: why not node.pass++; node = node.next[c]; (the "prefix" convention)? That's a real pattern used in some resources, but it breaks countWordsStartingWith for words that end exactly at the queried prefix.

Trace "apple" under that convention:

| Before move | `pass++` on                                  |
| ----------- | -------------------------------------------- |
| `root`      | `root.pass = 1`                              |
| `a`         | `a.pass = 1`                                 |
| `p_1`       | `p_1.pass = 1`                               |
| `p_2`       | `p_2.pass = 1`                               |
| `l`         | `l.pass = 1`                                 |
| `e`         | `e.pass = **0**` ← never reached by `pass++` |

Now countWordsStartingWith("apple") returns 'e'.pass = 0. Wrong — should be 1.
You'd have to compensate by querying node.pass + node.end, which then double-counts on non-terminal nodes. It's the wrong invariant for this problem.

# LeetCode Trie Problem Map

| Problem                                | Difficulty | Trie role              | Key idea                                                  |
| -------------------------------------- | ---------- | ---------------------- | --------------------------------------------------------- |
| 208. Implement Trie                    | Medium     | Basic trie             | search checks isEnd; startsWith only checks path          |
| 211. Add and Search Word               | Medium     | Wildcard DFS           | . branches to all 26 children                             |
| 212. Word Search II                    | Hard       | Trie + board DFS       | Prune board paths that are not trie prefixes              |
| 648. Replace Words                     | Medium     | Shortest root          | Return first isEnd node on the path                       |
| 677. Map Sum Pairs                     | Medium     | Prefix sum             | Each node stores sum of values under its prefix           |
| 1268. Search Suggestions System        | Medium     | Top-3 suggestions      | Each node stores up to 3 lexicographically smallest words |
| 421. Maximum XOR                       | Medium     | Bitwise trie           | Greedily choose opposite bit at each level                |
| 1804. Implement Trie II                | Medium     | Counts                 | Node stores pass and end counters                         |
| 1233. Remove Sub-Folders               | Medium     | Path trie              | Split paths by '/', mark terminal folders                 |
| 2416. Sum of Prefix Scores             | Hard       | Prefix counting        | Count how many words pass through each node               |
| 472. Concatenated Words                | Hard       | Trie + DP/DFS          | Check whether a word can be formed by other words         |
| 336. Palindrome Pairs                  | Hard       | Trie of reversed words | Store palindrome suffix information at nodes              |
| 642. Design Search Autocomplete System | Hard       | Trie + heap            | Store frequency at terminal nodes, collect top 3          |

# LeetCode 211 — Design Add and Search Words Data Structure

Why trie: The search string can contain `'.'`, which matches any letter. A trie lets you branch only where necessary.

Approach: Ordinary trie insertion. For search:

- Normal character: move to that child.
- `'.'`: recursively try all 26 children

Complexity:

- `addWord`: `O(L)`
- `search`: `O(L)` without dots; with d dots, worst-case `O(26^d x L)`. The constraints keep this manageable.

```java
public class WordDictionaryDemo {

  static class WordDictionary {

    static class TrieNode {
      TrieNode[] next = new TrieNode[26];
      boolean isEnd;
    }

    private final TrieNode root = new TrieNode();

    public void addWord(String word) {
      TrieNode currNode = root;
      for (char ch : word.toCharArray()) {
        int idx = ch - 'a';
        if (currNode.next[idx] == null) {
          currNode.next[idx] = new TrieNode();
        }
        currNode = currNode.next[idx];
      }
      currNode.isEnd = true;
    }

    public boolean search(String word) {
      return dfs(word, 0, root);
    }

    private boolean dfs(String word, int i, TrieNode currNode) {
      if (currNode == null) {
        return false;
      }
      if (i == word.length()) {
        return currNode.isEnd;
      }
      char ch = word.charAt(i);
      if (ch != '.') {
        return dfs(word, i + 1, currNode.next[ch - 'a']);
      }
      for (TrieNode child : currNode.next) {
        if (child != null && dfs(word, i + 1, child)) {
          return true;
        }
      }
      return false;
    }
  }

  public static void main(String[] args) {
    WordDictionary wd = new WordDictionary();
    wd.addWord("bad");
    wd.addWord("dad");
    wd.addWord("mad");

    System.out.println(wd.search("pad")); // false
    System.out.println(wd.search("bad")); // true
    System.out.println(wd.search(".ad")); // true
    System.out.println(wd.search("b..")); // true
  }
}
```

# Leetcode 648 Replace Words

In English, we have a concept called root, which can be followed by some other word to form another longer word - let's call this word derivative. For example, when the root "help" is followed by the word "ful", we can form a derivative "helpful".

Given a dictionary consisting of many roots and a sentence consisting of words separated by spaces, replace all the derivatives in the sentence with the root forming it. If a derivative can be replaced by more than one root, replace it with the root that has the shortest length.

Return the sentence after the replacement.

Example 1:

Input: dictionary = ["cat","bat","rat"], sentence = "the cattle was rattled by the battery"
Output: "the cat was rat by the bat"

Example 2:

Input: dictionary = ["a","b","c"], sentence = "aadsfasf absbs bbab cadsfafs"
Output: "a a b c"

```java
import java.util.*;

public class ReplaceWordsDemo {

  static class Solution {

    static class TrieNode {
      TrieNode[] next = new TrieNode[26];
      boolean isEnd;
    }

    static class Trie {
      private final TrieNode root = new TrieNode();

      void insert(String word) {
        TrieNode currNode = root;
        for (char ch : word.toCharArray()) {
          int idx = ch - 'a';
          if (currNode.next[idx] == null) {
            currNode.next[idx] = new TrieNode();
          }
          currNode = currNode.next[idx];
        }
        currNode.isEnd = true;
      }

      String shortestRoot(String word) {
        TrieNode currNode = root;
        StringBuilder prefix = new StringBuilder();
        for (int i = 0; i < word.length(); i++) {
          int idx = word.charAt(i) - 'a';
          if (currNode.next[idx] == null) {
            return word;
          }
          prefix.append(word.charAt(i));
          currNode = currNode.next[idx];
          if (currNode.isEnd) {
            return prefix.toString();
          }
        }
        return word;
      }
    }

    public String replaceWords(List<String> dictionary, String sentence) {
      Trie trie = new Trie();
      for (String root : dictionary) {
        trie.insert(root);
      }
      String[] words = sentence.split(" ");
      StringBuilder result = new StringBuilder();
      for (int i = 0; i < words.length; i++) {
        if (i > 0) {
          result.append(' ');
        }
        result.append(trie.shortestRoot(words[i]));
      }
      return result.toString();
    }
  }

  public static void main(String[] args) {
    Solution solution = new Solution();
    List<String> dictionary = Arrays.asList("cat", "bat", "rat");
    String sentence = "the cattle was rattled by the battery";
    System.out.println(solution.replaceWords(dictionary, sentence));
    // the cat was rat by the bat
  }
}
```
