/**
 * Reusable trie for ASCII input (lowercase, uppercase, digits, symbols).
 * Child lookup is O(1): node.next[c] uses the raw char code (0..127).
 */
class TrieNode {
  TrieNode[] next = new TrieNode[128];
  boolean isEnd;
}

public class Trie {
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
