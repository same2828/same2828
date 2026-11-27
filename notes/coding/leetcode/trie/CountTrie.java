class CountTrieNode {
  CountTrieNode[] next = new CountTrieNode[128];
  int pass; // words whose path passes through this node
  int end; // words ending exactly here
}

public class CountTrie {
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
