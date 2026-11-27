/*
--------------------------------------------------------------------------------
Usage
-----
javac LCRunner.java
java LCRunner

Alternative
-----------
Change `public class LCRunner` to `class Main`
javac LCRunner.java
java Main
--------------------------------------------------------------------------------
*/

import java.util.*;
import java.util.concurrent.*;
import java.util.function.*;
import java.util.regex.*;
import java.util.stream.*;

public class LCRunner {
  public static void main(String[] args) {
    Solution solution = new Solution();

    // Example 1
    int[][] costs1 = {
      { 17, 2, 17 },
      { 16, 16, 5 },
      { 14, 3, 19 }
    };
    runTest("Example 1", solution, costs1, 10);

    // Example 2
    int[][] costs2 = {
      { 7, 6, 2 }
    };
    runTest("Example 2", solution, costs2, 2);
  }

  private static void runTest(String name, Solution solution, int[][] costs, int expected) {
    int actual = solution.minCost(costs);
    System.out.println("--------------------------------------------------");
    System.out.println(name);
    System.out.println("--------------------------------------------------");
    System.out.println("Input:    " + Arrays.deepToString(costs));
    System.out.println("Expected: " + expected);
    System.out.println("Actual:   " + actual);
    if (actual == expected) {
      System.out.println("Result: PASS");
    } else {
      System.out.println("Result: FAIL");
    }
    System.out.println();
  }
}

class Solution {
  private int[][] costs;
  private Integer[][] memo;
  private static final int COLORS = 3;
  int n;

  public int minCost(int[][] costs) {
    if (costs == null || costs.length == 0) {
      return 0;
    }

    this.costs = costs;
    this.n = costs.length;

    // currColor can be 0, 1, 2, or 3.
    // 3 is a sentinel meaning "no previous house".
    this.memo = new Integer[n][COLORS + 1];

    return dp(0, COLORS);
  }

  // Minimum cost to paint houses i..n-1,
  // given that house i-1 was painted currColor.
  // currColor == COLORS means there is no previous house.
  private int dp(int i, int currColor) {
    if (i == n) {
      return 0;
    }

    if (memo[i][currColor] != null) {
      return memo[i][currColor];
    }

    int result = Integer.MAX_VALUE;

    for (int nextColor = 0; nextColor < COLORS; nextColor++) {
      if (nextColor == currColor) {
        continue;
      }

      result = Math.min(result, costs[i][nextColor] + dp(i + 1, nextColor));
    }

    return memo[i][currColor] = result;
  }
}
