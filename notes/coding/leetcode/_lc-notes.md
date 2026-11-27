# Table of Contents

- [Table of Contents](#table-of-contents)
- [Resources](#resources)
  - [Leetcode Study Patterns](#leetcode-study-patterns)
  - [Leetcode Solutions](#leetcode-solutions)
- [Templates](#templates)
- [Definitions/Terminology](#definitionsterminology)
- [Edge Cases](#edge-cases)
  - [Array/List](#arraylist)
  - [Integers](#integers)
  - [Graph](#graph)
  - [Heap Priority Queue (HeapPQ)](#heap-priority-queue-heappq)
  - [String](#string)
- [Array](#array)
  - [Median](#median)
  - [Subsets](#subsets)
- [Ascii](#ascii)
- [Backtracking](#backtracking)
- [Binary Representation](#binary-representation)
  - [Build Number from Binary Digits](#build-number-from-binary-digits)
  - [Negative Numbers (Two's Complement)](#negative-numbers-twos-complement)
  - [Converting Binary String to Integer](#converting-binary-string-to-integer)
- [Bitwise Operators](#bitwise-operators)
  - [XOR](#xor)
    - [XOR Properties](#xor-properties)
  - [Bitmask/Bit Manipulation Tips/Tricks](#bitmaskbit-manipulation-tipstricks)
  - [Common Causes of Errors/Mistakes/Pitfalls](#common-causes-of-errorsmistakespitfalls)
  - [Check if a Number is a Power of 2](#check-if-a-number-is-a-power-of-2)
  - [Bit Manipulation](#bit-manipulation)
    - [Multiply by 2](#multiply-by-2)
    - [Divide by 2](#divide-by-2)
    - [Bit Shifting](#bit-shifting)
  - [Bitmask](#bitmask)
    - [Bitmask With All N Bits Set To 1](#bitmask-with-all-n-bits-set-to-1)
    - [Check if the i'th bit is set (to 1) in the binary form of the given number](#check-if-the-ith-bit-is-set-to-1-in-the-binary-form-of-the-given-number)
    - [Count the Number of Bits Set to 1 using Builtin Library](#count-the-number-of-bits-set-to-1-using-builtin-library)
    - [Set i'th bit](#set-ith-bit)
    - [Unset i'th bit](#unset-ith-bit)
    - [Flip i'th bit](#flip-ith-bit)
    - [XOR (`^`)](#xor-)
      - [Keeping track of Parity (Odd/Even)](#keeping-track-of-parity-oddeven)
      - [Unique Element Detection](#unique-element-detection)
      - [Flipping Bits](#flipping-bits)
      - [Swapping Numbers](#swapping-numbers)
      - [Toggling Parity](#toggling-parity)
- [BFS](#bfs)
  - [Find Nodes in Cycle](#find-nodes-in-cycle)
  - [Giving Unique ID to Each Subtree (Finding Duplicate Subtrees)](#giving-unique-id-to-each-subtree-finding-duplicate-subtrees)
- [Binary Search](#binary-search)
  - [lee215's binary search template](#lee215s-binary-search-template)
  - [Lower Bound](#lower-bound)
  - [Upper Bound](#upper-bound)
  - [Epsilon](#epsilon)
  - [`Arrays.binarySearch`](#arraysbinarysearch)
- [Binary Search Tree (BST)](#binary-search-tree-bst)
  - [Info](#info)
  - [Code](#code)
  - [Lowest Common Ancestor (LCA) - Binary Lifting/Binary Jumping](#lowest-common-ancestor-lca---binary-liftingbinary-jumping)
    - [Algorithm](#algorithm)
    - [Algorithm 2](#algorithm-2)
      - [Pre-Processing](#pre-processing)
      - [Query Resolution](#query-resolution)
    - [Implementation](#implementation)
  - [DFS Re-Rooting](#dfs-re-rooting)
- [Common Causes of Errors](#common-causes-of-errors)
- [Cumulative Sum (Line Sweep)](#cumulative-sum-line-sweep)
- [Custom Implementations](#custom-implementations)
  - [Power / Binary Exponentian](#power--binary-exponentian)
- [Data Types](#data-types)
  - [Floating Point Numbers](#floating-point-numbers)
    - [Double Precision/Floating Point Precision Loss](#double-precisionfloating-point-precision-loss)
- [Dynamic Programming](#dynamic-programming)
  - [Top Down vs Bottom Up](#top-down-vs-bottom-up)
    - [Bottom Up](#bottom-up)
    - [Top Down](#top-down)
  - [Global Variables](#global-variables)
  - [Array Index Methods](#array-index-methods)
    - [Both Ends of Array using on `i`](#both-ends-of-array-using-on-i)
  - [1-Indexed Array](#1-indexed-array)
  - [Boolean to Integer Hack](#boolean-to-integer-hack)
  - [Digit DP](#digit-dp)
  - [Handling Edge Cases for Memoisation](#handling-edge-cases-for-memoisation)
    - [Comparing with Initial Value to Skip](#comparing-with-initial-value-to-skip)
    - [Using a GLOBAL `static final` Sentinel Value for Base Case](#using-a-global-static-final-sentinel-value-for-base-case)
  - [Preventing Integer Overflow/Underflow](#preventing-integer-overflowunderflow)
    - [Example 1](#example-1)
    - [Example 2](#example-2)
  - [Common Causes of Errors](#common-causes-of-errors-1)
- [DFS](#dfs)
  - [DFS Cycle Find](#dfs-cycle-find)
  - [DFS Cycle Removal](#dfs-cycle-removal)
- [Exponential](#exponential)
  - [2^x that does NOT Overflow](#2x-that-does-not-overflow)
- [Formulas](#formulas)
  - [Convert 2D Matrix Cell Coordinate (i, j) to Index Number (Flatten 2D Matrix)](#convert-2d-matrix-cell-coordinate-i-j-to-index-number-flatten-2d-matrix)
    - [Decoding Index Number Back to 2D Matrix Cell](#decoding-index-number-back-to-2d-matrix-cell)
  - [Binary Search on 2D Matrix Using Single Index 'mid'](#binary-search-on-2d-matrix-using-single-index-mid)
  - [Filter out numbers that end with digit `k`](#filter-out-numbers-that-end-with-digit-k)
  - [Flatten 2D Grid to Single Array + Shifting](#flatten-2d-grid-to-single-array--shifting)
  - [Middle Element to Avoid Integer Overflow](#middle-element-to-avoid-integer-overflow)
- [Graph](#graph-1)
  - [Data Structure](#data-structure)
  - [Complete Graph](#complete-graph)
  - [Connected Graph](#connected-graph)
  - [Eulerian Path / Eulerian Circuit](#eulerian-path--eulerian-circuit)
  - [Hamiltonian Path](#hamiltonian-path)
  - [Minimum Spanning Tree](#minimum-spanning-tree)
    - [Kruskal's Algorithm](#kruskals-algorithm)
    - [Prim's Algorithm](#prims-algorithm)
  - [Single-Source Shortest Path](#single-source-shortest-path)
    - [Dijkstra's Algorithm](#dijkstras-algorithm)
      - [Overview](#overview)
      - [How It Works](#how-it-works)
    - [Bellman-Ford's Algorithm](#bellman-fords-algorithm)
      - [Overview](#overview-1)
      - [How It Works](#how-it-works-1)
      - [Example](#example)
      - [Implementation](#implementation-1)
    - [Shortest Path Faster Algorithm (SPFA)](#shortest-path-faster-algorithm-spfa)
      - [Overview](#overview-2)
      - [How It Works](#how-it-works-2)
      - [Worked Example](#worked-example)
  - [All-Pairs Shortest Path](#all-pairs-shortest-path)
    - [Floyd-Warshall's Algorithm](#floyd-warshalls-algorithm)
  - [Topological Sort](#topological-sort)
  - [Manhattan Distance](#manhattan-distance)
- [Hacks/Tricks](#hackstricks)
  - [Array Wrap Around](#array-wrap-around)
  - [Array Indexing `0` or `1` using `sign`](#array-indexing-0-or-1-using-sign)
  - [Bitwise OR `|` for True/False](#bitwise-or--for-truefalse)
  - [`char`](#char)
  - [Constants](#constants)
  - [Convert String to Int (for time purposes)](#convert-string-to-int-for-time-purposes)
  - [Division](#division)
    - [Ceil Division](#ceil-division)
    - [Ceil Division for Median](#ceil-division-for-median)
  - [Flatten 2D Matrix into Stateful String and Check Neighbours of currCell](#flatten-2d-matrix-into-stateful-string-and-check-neighbours-of-currcell)
  - [Index Matching for Modulo Pair Groups](#index-matching-for-modulo-pair-groups)
  - [Index Shifting When Deleting an Element](#index-shifting-when-deleting-an-element)
  - [Index Ranges](#index-ranges)
  - [K'th Largest \& K'th Smallest](#kth-largest--kth-smallest)
  - [Use 0 instead of -1 if TLE](#use-0-instead-of--1-if-tle)
  - [Uses of 3D array `int[][][]`](#uses-of-3d-array-int)
- [Heap Priority Queue](#heap-priority-queue)
  - [Complexity Analysis](#complexity-analysis)
  - [K'th Largest](#kth-largest)
  - [K'th Smallest](#kth-smallest)
  - [Index Heap/Index Priority Queue](#index-heapindex-priority-queue)
- [Infinity](#infinity)
- [Intervals](#intervals)
  - [Closed Intervals](#closed-intervals)
  - [Open Intervals](#open-intervals)
  - [Half-Closed/Half-Open Intervals](#half-closedhalf-open-intervals)
- [LeetCode Patterns](#leetcode-patterns)
- [`long` or `long long` Type](#long-or-long-long-type)
- [Math](#math)
  - [Branching](#branching)
  - [Brackets](#brackets)
  - [Combinatorics](#combinatorics)
    - [Permutation](#permutation)
      - [Permutation WITH Repetition](#permutation-with-repetition)
      - [Permutation WITHOUT Repetition](#permutation-without-repetition)
      - [Distinct Permutation](#distinct-permutation)
    - [Combination](#combination)
      - [Combination WITHOUT Repetition](#combination-without-repetition)
      - [Combination WITH Repetition](#combination-with-repetition)
      - [nCr == (n-1)C(r-1) + (n-1)Cr](#ncr--n-1cr-1--n-1cr)
      - [Finding Total Number of Combinations](#finding-total-number-of-combinations)
      - [Code](#code-1)
        - [Iterative Pascal's Triangle](#iterative-pascals-triangle)
        - [Recursive nCr()/nCk()](#recursive-ncrnck)
      - [Number of Unique Combinations/Subsets Possible](#number-of-unique-combinationssubsets-possible)
  - [Digits](#digits)
    - [Create Number Recursively](#create-number-recursively)
    - [Count/Find Number of Digits in an Integer/Number](#countfind-number-of-digits-in-an-integernumber)
  - [Division](#division-1)
  - [Exponent](#exponent)
    - [Rules](#rules)
  - [Factor](#factor)
    - [Euclidean Algorithm](#euclidean-algorithm)
    - [Prime Factorisation Method](#prime-factorisation-method)
    - [Check if number is a prime number](#check-if-number-is-a-prime-number)
  - [Logarithm](#logarithm)
    - [Rules](#rules-1)
    - [Closest Power of 2](#closest-power-of-2)
  - [`Math.ceil(a/b)` / `std::ceil(a/b)`](#mathceilab--stdceilab)
  - [Modulus (%)](#modulus-)
    - [Get Digits of Number (Individually)](#get-digits-of-number-individually)
  - [Number Theory](#number-theory)
    - [Operations on Even/Odd Numbers](#operations-on-evenodd-numbers)
  - [Parity (Odd/Even)](#parity-oddeven)
    - [Check if number is ODD](#check-if-number-is-odd)
  - [Probability](#probability)
  - [Proof (Theorems)](#proof-theorems)
  - [Scientific Notation](#scientific-notation)
  - [Sequences](#sequences)
    - [Arithmetic Sequence](#arithmetic-sequence)
      - [Sum of AP (Arithmetic Progression)](#sum-of-ap-arithmetic-progression)
        - [Number of Subarrays](#number-of-subarrays)
    - [Geometric Sequence](#geometric-sequence)
      - [Sum of GP (Geometric Progression)](#sum-of-gp-geometric-progression)
    - [Greatest Common Divisor (GCD)](#greatest-common-divisor-gcd)
- [Optimisations/Optimizations](#optimisationsoptimizations)
  - [Data Structures](#data-structures)
  - [CPP/C+](#cppc)
  - [Java](#java)
  - [Cache Locality for Dynamic Programming Memoisation](#cache-locality-for-dynamic-programming-memoisation)
  - [Caching](#caching)
- [Prefix Sum](#prefix-sum)
  - [Version 1](#version-1)
  - [Version 2](#version-2)
  - [Get Subarray Sum Between Indices i...j (inclusive) || Get Subarray Sum Between `nums[i] to nums[j]` INCLUSIVE](#get-subarray-sum-between-indices-ij-inclusive--get-subarray-sum-between-numsi-to-numsj-inclusive)
  - [Left Prefix Sum + Right Prefix Sum + Bottom Up DP](#left-prefix-sum--right-prefix-sum--bottom-up-dp)
    - [Version 1 - `dp[n+1]`](#version-1---dpn1)
    - [Version 2 - `dp[n+2]`](#version-2---dpn2)
  - [Prefix Sum Average](#prefix-sum-average)
  - [Suffix Sum](#suffix-sum)
- [Random Trivial Knowledge](#random-trivial-knowledge)
  - [Comparisons](#comparisons)
- [Ranges](#ranges)
  - [UpperBound - LowerBound (`[0:high] - [0:low]`) to get `[low:high]`](#upperbound---lowerbound-0high---0low-to-get-lowhigh)
  - [Index](#index)
- [Sliding Window](#sliding-window)
  - [The 4 Patterns to Memorize](#the-4-patterns-to-memorize)
  - [1. Longest / Maximum Window](#1-longest--maximum-window)
    - [Example - Longest Substring Without Repeating Characters](#example---longest-substring-without-repeating-characters)
    - [Optimization: Store Last Seen Index](#optimization-store-last-seen-index)
  - [2. Shortest / Minimum Window](#2-shortest--minimum-window)
    - [Example - Minimum Size Subarray Sum](#example---minimum-size-subarray-sum)
    - [Dealing/Handling with Negative Numbers](#dealinghandling-with-negative-numbers)
  - [3. Fixed Window Size K](#3-fixed-window-size-k)
    - [Example - Maximum Sum of Subarray of Size K](#example---maximum-sum-of-subarray-of-size-k)
  - [4. At Most K](#4-at-most-k)
    - [Example - Longest Substring with At Most K Distinct Characters](#example---longest-substring-with-at-most-k-distinct-characters)
  - [5. Exactly K](#5-exactly-k)
    - [At Most K vs Exactly K](#at-most-k-vs-exactly-k)
    - [Example - Subarrays With K Different Integers](#example---subarrays-with-k-different-integers)
  - [6. Monotonic Deque (Fixed-Size Sliding Window)](#6-monotonic-deque-fixed-size-sliding-window)
    - [Why Remove Smaller Elements?](#why-remove-smaller-elements)
    - [Monotonic Decreasing Deque for Maximum](#monotonic-decreasing-deque-for-maximum)
    - [Monotonic Increasing Deque for Minimum](#monotonic-increasing-deque-for-minimum)
    - [Summary](#summary)
  - [Why `right - left + 1` Counts Subarrays](#why-right---left--1-counts-subarrays)
  - [Minimum Window / Cover Problems](#minimum-window--cover-problems)
    - [Example - Minimum Window Substring](#example---minimum-window-substring)
  - [Longest Repeating Character Replacement](#longest-repeating-character-replacement)
    - [Generalized](#generalized)
  - [Count Frequencies in a Fixed Window](#count-frequencies-in-a-fixed-window)
    - [Example Permutation in Strine](#example-permutation-in-strine)
  - [Product / Sum Constraints](#product--sum-constraints)
  - [Sliding Window Constraints/Limitations](#sliding-window-constraintslimitations)
    - [Rule](#rule)
  - [HashMap vs Array](#hashmap-vs-array)
  - [Common Mistakes](#common-mistakes)
    - [Forgetting `+1`](#forgetting-1)
    - [Using `if` instead of `while`](#using-if-instead-of-while)
    - [Updating at the wrong time](#updating-at-the-wrong-time)
    - [Letting `left` move backwards](#letting-left-move-backwards)
    - [Ignoring monotonicity](#ignoring-monotonicity)
  - [Sliding Window Invariant](#sliding-window-invariant)
    - [Longest](#longest)
    - [Shortest](#shortest)
  - [Decision Tree](#decision-tree)
  - [Complexity](#complexity)
  - [Space Complexity](#space-complexity)
  - [Cheat Sheet](#cheat-sheet)
- [String](#string-1)
  - [Characters](#characters)
  - [Java](#java-1)
  - [Substrings + Palindrome](#substrings--palindrome)
  - [Strings/Substrings](#stringssubstrings)
  - [Array Indexing for Single Pass Forwards + Backwards](#array-indexing-for-single-pass-forwards--backwards)
  - [Build Longest Common Subsequence (LCS) from Memo](#build-longest-common-subsequence-lcs-from-memo)
  - [Longest Palindromic Substring / Longest Common Subsequence](#longest-palindromic-substring--longest-common-subsequence)
    - [Bottom Up DP](#bottom-up-dp)
      - [Method 1](#method-1)
      - [Method 2](#method-2)
- [String Hashing](#string-hashing)
- [Subsequence](#subsequence)
- [Time Complexity](#time-complexity)
  - [Dynamic Programming Time Complexity](#dynamic-programming-time-complexity)
- [TreeMap](#treemap)
- [TreeSet](#treeset)
- [Trie](#trie)
- [Union Find](#union-find)
  - [Path Compression](#path-compression)
  - [Union by Rank](#union-by-rank)
  - [Formula to convert matrix cell coordinate (i, j) to index number](#formula-to-convert-matrix-cell-coordinate-i-j-to-index-number)
  - [Handling Strings](#handling-strings)
  - [Connected Components](#connected-components)

# Resources

- [USACO](https://usaco.guide/dashboard)
- [CP-Algorithms](https://cp-algorithms.com/)
- [TopCoder](https://www.topcoder.com/thrive/)
- [Leetcode Patterns](https://seanprashad.com/leetcode-patterns/)

https://github.com/thuva4/Algorithms

https://thuva4.github.io/Algorithms

https://github.com/me-shaon/Algorithms_Example/blob/master/BellmanFord/Java/BellmanFord.java

https://leetcode.com/problemset/all/

https://github.com/liquidslr/leetcode-company-wise-problems

## Leetcode Study Patterns

https://docs.google.com/spreadsheets/d/1EEYzyD_483B-7CmWxsJB_zycdv4Y5dxnzcoEQtaIfuk/edit?gid=329533698#gid=329533698

https://thita.ai/dsa-patterns-sheet

https://neetcode.io/practice/practice/allNC

https://rutvij26.github.io/leetcode-wiki/

https://github.com/rgbedin/interview-prep/blob/main/algo-sheet.md

https://jwl-7.github.io/leetcode-cheatsheet/

https://leetcode-cheatsheet.vercel.app/

https://www.enkr1.com/interview_preparation_materials/

https://zerotomastery.io/cheatsheets/data-structures-and-algorithms-cheat-sheet/

## Leetcode Solutions

https://leetcode.doocs.org/en/lc/1/

https://leetcode.ca/

# Templates

**Java**

```java
import java.io.*;
import java.math.*;
import java.security.*;
import java.text.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.function.*;
import java.util.regex.*;
import java.util.stream.*;

class Solution {
  public int myMethod(List<Integer> nums) {
    return 0;
  }

  // public static void main(String[] args) {
  //   Solution s = new Solution();
  //   List<Integer> l = Arrays.asList(1, 2, 3);
  //   int result = s.myMethod(l);
  //   System.out.println("Result: " + result);
  // }
}

public class MyClass {
  public static void main(String[] args) {
    Solution s = new Solution();
    List<Integer> l = Arrays.asList(1, 2, 3);
    int result = s.myMethod(l);
    System.out.println("Result: " + result);
  }
}
```

**CPP/C++**

```cpp
#include <iostream>
#include <bits/stdc++.h>

// using namespace std;

class Solution {
public:
  int myMethod() {
    return 0;
  }
}

int main() {
  Solution s;
  std::cout << "result = " << s.myMethod() << "\n";
  return 0;
}
```

# Definitions/Terminology

- Palindromic = String/Integer that reads the same forward and backward
- Subarray = A contiguous/continuous non-empty sequence of elements within an array
- Subsequence = An array that can be derived from another array by deleting some or no elements WITHOUT changing the order of the remaining elements
- Subset = A selection of elements (possibly none) of the array
- Substring = A contiguous/continuous non-empty sequence of characters within a string

- **Subarray = A contiguous/CONTINUOUS sequence of elements (part of an array) whose relative ordering IS kept (contiguous subsequence)**
- **Subsequence = A sequence of elements (part of an array) NOT necessarily contiguous/continuous but whose relative ordering IS kept**
- **Subset = Any possible combination of elements (part of an array) NOT necessarily contiguous, whose relative ordering does NOT have to be kept and contains the empty set `{}`**
- **Combination = A selection of some/all elements from an array (where the order of selection does NOT matter)**
- **Lexicographically Smallest = A string `a` is lexicographically smaller than a string `b` IFF `a.length() == b.length()` AND in the first position where `a` and `b` differ, string `a` has a letter that appears earlier in the alphabet than the corresponding letter in string `b`. Otherwise the shorter string is the lexicographically smaller one (i.e. if the first `Math.min(a.length, b.length)` characters do NOT differ, then the shorter string is the lexicographically smaller one)**
- **Permutation = A rearrangement of ALL the elements of an array (where order DOES matter)**
- **Subtree = In a rooted tree, the subtree of some node `v` is the set of all vertices whose their path to the root contains `v`**

# Edge Cases

## Array/List

Empty array/list

An array/list of empty strings `''`

## Integers

If we have negatives, then CANNOT use `Integer.MIN_VALUE`

- Instead just initialise it to first value of values array given i.e. `int result = vals[0];`

In Java, `Double.MIN_VALUE` is actually a positive number, so we have to use `-Double.MAX_VALUE` or `Double.NEGATIVE_INFINITY`

## Graph

- Graph with NO edges (i.e. disconnected graph)
  - Then CANNOT use `int n = edges.length;`
- A node/vertex with NO neighbours
  - When looping over neighbours need to add default value `for (int nei : graph.getOrDefault(u, new ArrayList<>())`
  - Need to initialise `result[i]` to be `vals[i]` BEFORE calling `dfs()` if `dfs()` does NOT handle case where node has no neighbours
    ```java
    int[] result = new int[n];
    // Initialise BEFOREHAND
    for (int i = 0; i < n; i++) {
      result[i] = values[i];
    }
    for (int i = 0; i < n; i++) {
      result[i] = dfs(i);
    }
    ```

## Heap Priority Queue (HeapPQ)

- If `vals[]` contains NEGATIVE values, and we are trying to find MAX sum, then check if `vals[i] > 0` before inserting into pq
  ```java
  for (int nei : graph.getOrDefault(i, new ArrayList<>())) {
    if (vals[nei] > 0) {
      pq.offer(vals[nei]);
    }
  }
  ```

## String

- Empty String `''`
- Null `null`
- Note compare strings with **`.equals()`** and NOT `==`

# Array

## Median

```java
class Solution {
  public double findMedian(int[] arr) {
    // Sort the arr
    Arrays.sort(arr);
    // Get the length of the arr
    int n = arr.length;
    // If the length is odd, return the middle element
    if (n % 2 == 1) {
      return arr[n / 2]; // 0 indexing means can use Math.floor(n/2). e.g. [0, 1, 2, 3, 4]
    }
    // If the length is even, return the average of the two middle elements. arr = [0, 1, 2, 3]
    return (double) (arr[(n / 2) - 1] + arr[n / 2]) / 2.0;
  }
}
```

## Subsets

The number of unique subsets in an array == `2^N` -> we can include/exclude each number

Generating subsets

```java
class Solution {
  int[] nums;
  List<List<Integer>> allSubsets;

  List<List<Integer>> generateSubsets(int[] nums) {
    this.nums = nums;
    this.allSubsets = new ArrayList<>();
    generateSubsets(0, new ArrayList<>());
    return allSubsets;
  }

  void generateSubsets(int i, List<Integer> currSubset) {
    // Base case: i reached end of nums
    // Add the current currSubset to allSubsets
    if (i == nums.length) {
      allSubsets.add(new ArrayList<>(currSubset));
      return;
    }
    // Generate allSubsets with nums[i]
    currSubset.add(nums[i]);
    generateSubsets(nums, i + 1, currSubset, allSubsets);
    currSubset.remove(currSubset.size() - 1);
    // Generate allSubsets without nums[i]
    generateSubsets(nums, i + 1, currSubset, allSubsets);
  }
}
```

# Ascii

Direct ASCII Mapping:
Standard ASCII values range from 0 to 127.
This includes uppercase letters (`'A'` is 65), lowercase letters (`'a'` is 97), digits, and symbols.
By defining `std::vector<int> map(128, 0)`, the code allocates a slot for every possible standard ASCII character.
When you write `map[ch]`, the char `ch` is implicitly cast to its integer ASCII value, which serves directly as the index.

| Dec | Char                          | Dec |  Char   | Dec | Char | Dec |  Char   |
| --- | ----------------------------- | --- | :-----: | --- | :--: | --- | :-----: |
| 0   | `NUL` (null)                  | 32  | `SPACE` | 64  | `@`  | 96  | `` ` `` |
| 1   | `SOH` (start of heading)      | 33  |   `!`   | 65  | `A`  | 97  |   `a`   |
| 2   | `STX` (start of text)         | 34  |   `"`   | 66  | `B`  | 98  |   `b`   |
| 3   | `ETX` (end of text)           | 35  |   `#`   | 67  | `C`  | 99  |   `c`   |
| 4   | `EOT` (end of transmission)   | 36  |   `$`   | 68  | `D`  | 100 |   `d`   |
| 5   | `ENQ` (enquiry)               | 37  |   `%`   | 69  | `E`  | 101 |   `e`   |
| 6   | `ACK` (acknowledge)           | 38  |   `&`   | 70  | `F`  | 102 |   `f`   |
| 7   | `BEL` (bell)                  | 39  |   `'`   | 71  | `G`  | 103 |   `g`   |
| 8   | `BS` (backspace)              | 40  |   `(`   | 72  | `H`  | 104 |   `h`   |
| 9   | `TAB` (horizontal tab)        | 41  |   `)`   | 73  | `I`  | 105 |   `i`   |
| 10  | `LF` (NL line feed, new line) | 42  |   `*`   | 74  | `J`  | 106 |   `j`   |
| 11  | `VT` (vertical tab)           | 43  |   `+`   | 75  | `K`  | 107 |   `k`   |
| 12  | `FF` (NP form feed, new page) | 44  |   `,`   | 76  | `L`  | 108 |   `l`   |
| 13  | `CR` (carriage return)        | 45  |   `-`   | 77  | `M`  | 109 |   `m`   |
| 14  | `SO` (shift out)              | 46  |   `.`   | 78  | `N`  | 110 |   `n`   |
| 15  | `SI` (shift in)               | 47  |   `/`   | 79  | `O`  | 111 |   `o`   |
| 16  | `DLE` (data link escape)      | 48  |   `0`   | 80  | `P`  | 112 |   `p`   |
| 17  | `DC1` (device control 1)      | 49  |   `1`   | 81  | `Q`  | 113 |   `q`   |
| 18  | `DC2` (device control 2)      | 50  |   `2`   | 82  | `R`  | 114 |   `r`   |
| 19  | `DC3` (device control 3)      | 51  |   `3`   | 83  | `S`  | 115 |   `s`   |
| 20  | `DC4` (device control 4)      | 52  |   `4`   | 84  | `T`  | 116 |   `t`   |
| 21  | `NAK` (negative acknowledge)  | 53  |   `5`   | 85  | `U`  | 117 |   `u`   |
| 22  | `SYN` (synchronous idle)      | 54  |   `6`   | 86  | `V`  | 118 |   `v`   |
| 23  | `ETB` (end of trans. block)   | 55  |   `7`   | 87  | `W`  | 119 |   `w`   |
| 24  | `CAN` (cancel)                | 56  |   `8`   | 88  | `X`  | 120 |   `x`   |
| 25  | `EM` (end of medium)          | 57  |   `9`   | 89  | `Y`  | 121 |   `y`   |
| 26  | `SUB` (substitute)            | 58  |   `:`   | 90  | `Z`  | 122 |   `z`   |
| 27  | `ESC` (escape)                | 59  |   `;`   | 91  | `[`  | 123 |  `{ `   |
| 28  | `FS` (file separator)         | 60  |   `<`   | 92  | `\`  | 124 |  `\|`   |
| 29  | `GS` (group separator)        | 61  |   `=`   | 93  | `]`  | 125 |   `}`   |
| 30  | `RS` (record separator)       | 62  |   `>`   | 94  | `^`  | 126 |   `~`   |
| 31  | `US` (unit separator)         | 63  |   `?`   | 95  | `_`  | 127 |  `DEL`  |

# Backtracking

In `dfs(i)` call

```java
int dfs(i) {
  for (int num : nums) {
    memo[i] += nums[i];
    dfs(i + 1);
    memo[i] -= nums[i];
  }
}
```

Backtracking is a method to generate all permutations/combinations/subsets in `O(1)` time

- MODIFY state (i.e. swap elements) BEFORE the `dfs()` call in `O(1)` time and UN-MODIFY state (i.e. unswap elements) AFTER the `dfs()` call in `O(1)` time
- DFS + Backtracking

[Resource](https://dimosr.github.io/backtracking-vs-depth-first-search)

Examples

- 1947.maximum-compatibility-score-sum

# Binary Representation

The base/radix is 2

Digits are 0 and 1

| Bit Position |   3    |   2    |   1    |   0    |
| :----------: | :----: | :----: | :----: | :----: |
|    Power     | `2^3`  | `2^2`  | `2^1`  | `2^0`  |
|    Value     |  `8`   |  `4`   |  `2`   |  `1`   |
|    Binary    | `1000` | `0100` | `0010` | `0001` |

| Bit Position |      7      |      6      |      5      |      4      |
| :----------: | :---------: | :---------: | :---------: | :---------: |
|    Power     |    `2^7`    |    `2^6`    |    `2^5`    |    `2^4`    |
|    Value     |    `128`    |    `64`     |    `32`     |    `16`     |
|    Binary    | `1000 0000` | `0100 0000` | `0010 0000` | `0001 0000` |

| Bit Position |        11        |        10        |        9         |        8         |
| :----------: | :--------------: | :--------------: | :--------------: | :--------------: |
|    Power     |      `2^11`      |      `2^10`      |      `2^9`       |      `2^8`       |
|    Value     |      `2048`      |      `1024`      |      `512`       |      `256`       |
|    Binary    | `1000 0000 0000` | `0100 0000 0000` | `0010 0000 0000` | `0001 0000 0000` |

**`1 byte == 8 bits`**
**`char = 1 byte = 8 bits`**
**`int = 4 bytes = 32 bits`**
**`long long = 8 bytes = 64 bits`**
**`double = 8 bytes = 64 bits`**

The most significant bit (**MSB**) (the bit furthest to the LEFT) (also known as highest bit) is used to represent the sign of a number, where `0` indicates a POSITIVE (`+`) value and `1` indicates a NEGATIVE (`-`) value

The least significant bit (**LSB**) (the bit furthest to the RIGHT)

Binary representations can be BUILT on top of each other using either `+` or `|`

```
15 = 8 + 4 + 2 + 1

15 == 1111

8  == 1000
4  == 0100
2  == 0010
1  == 0001
```

## Build Number from Binary Digits

Build from LEFT to RIGHT

```java
int[] binaryRep = new int[n];
// Populate binaryRep with 0s and 1s...
int num = 0;
for (int i = n - 1; i >= 0; i--) {
  if (binaryRep[i] == 1) {
    // n - 1 because [(n - 1) - 0  + 1] == n
    num += (int) Math.pow(2, n - 1 - i);
  }
}
```

## Negative Numbers (Two's Complement)

To represent a negative number in binary, we utilise `"Two's Complement"`

- Negative numbers are represented by taking the binary representation of the positive counterpart and then inverting all the bits (changing `0s to 1s` and `1s to 0s`) AND adding `1` to the result

Example for `-1`:

- Step 1. Positive Counterpart = `1` = `0001`
- Step 2. Invert all bits = `1110`
- Step 3. Add 1 = `1111`

For an `n-bit` binary number the representation of `-x == 2^(n) - x`

- `int` = `32 bit` number
- `-x == 2^(32) - x`

## Converting Binary String to Integer

Read string **BACKWARDS/REVERSE (RIGHT TO LEFT)** to construct integer

- i.e. `String s = "1011"`, we need to read from index `s.length() - 1` to `0`

When converting a binary string (like `"1011"`) to an integer, you process the string from right to left (from the **least** significant bit to the **most** significant bit)

This is because the rightmost character represents the lowest bit (2^0), and each character to the left represents a higher power of `2`

For example, `"1011"`:

```
'1' at index 3 (rightmost) = 2^0 = 1
'1' at index 2 = 2^1 = 2
'0' at index 1 = 2^2 = 4
'1' at index 0 (leftmost) = 2^3 = 8
So, you sum: 8 + 0 + 2 + 1 = 11.
```

# Bitwise Operators

| Bitwise Operation  | Code         | Definition                                                                                                                                                            |
| ------------------ | ------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --- |
| AND                | **`x & y`**  | If both bits in the compared position of the bit patterns are 1, the bit in the resulting bit pattern is 1, otherwise 0                                               |
| OR                 | **`x \| y`** | If both bits in the compared position of the bit patterns are 0, the bit in the resulting bit pattern is 0, otherwise 1                                               |
| NOT/NEG            | **`~x`**     | Flips the bits of the number i.e. if the ith bit is 0, it will change it to 1 and vice versa                                                                          |
| Exclusive-Or (XOR) | **`x ^ y`**  | If BOTH bits in the compared position of the bit patterns are 0 or 1, the bit in the resulting bit pattern is 0, otherwise 1                                          |
| Left Shift         | **`x << n`** | MULTIPLIES the number `x` by `2^n` (`x << n == x * 2^n`) <br> Moves/Shifts each bit `n` positions to the LEFT <br> Left-end bit vanishes; right-end bit replaced by 0 |
| Right Shift        | **`x >> n`** | DIVIDES the number `x` by `2^n` (`x >> n == x / 2^n`) <br> Moves/Shifts each bit `n` positions to the RIGHT <br> Right-end bit vanishes; left-end bit replaced by 0   |     |

| AND (`&`) | 0   | 1   |
| --------- | --- | --- |
| 0         | 0   | 0   |
| 1         | 0   | 1   |

| OR (`\|`) | 0   | 1   |
| --------- | --- | --- |
| 0         | 0   | 1   |
| 1         | 1   | 1   |

| NEG (`~`) | 0   | 1   |
| --------- | --- | --- |
| `~`       | 1   | 0   |

| XOR (`^`) | 0   | 1   |
| --------- | --- | --- |
| 0         | 0   | 1   |
| 1         | 1   | 0   |

OR (`|`) == `+`

XOR (`^`) == `-`

**`(x << n)`** MULTIPLES the number `x` by `2^n`

**`(x >> n)`** DIVIDES the number `x` by `2^n`

**`x | (1 << n)`** SETS the `n'th` bit of the number `x` to `1`

**`x & ~(1 << n)`** SETS the `n'th` bit of the number `x` to `0`

**`x ^ (1 << n)`** FLIPS the `n'th` bit of the number `x` to `0`

## XOR

### XOR Properties

If `XOR(arr1+arr2) == 0` then `XOR(arr1) == XOR(arr2)`

If `a ^ b ^ c ^ d = 0` then:

```
a = b ^ c ^ d
a ^ b = c ^ d
a ^ b ^ c = d
```

`a ^ a = 0`: Any number XOR-ed with itself results in zero `0`

`a ^ 0 = a`: Any number XOR-ed with zero remains unchanged

`a ^ b = b ^ a`: The order of the operands does NOT matter in XOR operations

`a ^ (b ^ c) = (a ^ b) ^ c`: XOR operations can be grouped in any order

If `c = a ^ b`, then `a = b ^ c` and `b = a ^ c`: This property is useful for finding missing elements

## Bitmask/Bit Manipulation Tips/Tricks

The bitmask of `-1` is a mask of all 1's (`0b11111111111111111111111111111111`)

If question asks for `&`, we can reset mask with `-1` or `((1 << n) - 1)` which is a bitmask of all 1's

- The reason is that in the next iteration when you `&` any number `x` with that bitmask, you get the same number `x` back

## Common Causes of Errors/Mistakes/Pitfalls

> Shifts involving negative values are NOT portable (implementation defined) [common source of errors/bugs]
> Always use unsigned values/variables when shifting to be safe/portable

> Bitwise Operators (`&`, `|`, `~`, `^`) have **LOWER** precedence than Boolean Comparison Operators (`!=`, `==`, `>`, `>=`, `<`, `<=`)
> so will always need to **wrap the bitwise/binary expression in NESTED brackets/parentheses BEFORE performing a boolean comparison**
> (common source of errors/bugs)

```java
// INCORRECT/INVALID
if (mask & (1 << i) != 0) { ... }
if (mask & (1 << i) > 0) { ... }


// Valid
if ((mask & (1 << i)) != 0) { ... }
if ((mask & (1 << i)) > 0) { ... }
```

Note: The 3 `if()` statements below are EQUIVALENT

```cpp
if ((mask & (1 << i)) != 0) { ... }

if ((mask & (1 << i)) > 0) { ... }

// Might NOT work in Java but valid in C++
if ((mask & (1 << i))) { ... }
```

```cpp
// Checks if i'th bit is set to 0 (i.e. "not set")
if (!(mask & (1 << i))) { ... }
```

If trying to bitshift a number by a large amount in **C++**, you may need to use a for loop to prevent `"shift exponent num is too large for 64-bit type 'long 'long'"` error

```cpp
// Does NOT work (invalid)
long long totalSubsets = ((long long) 1 << n) % mod; // Note: Using this 1 liner gives "shift exponent 97 is too large for 64-bit type 'long long'" error

// Works (valid)
long long totalSubsets = 1;
for (int i = 1; i <= n; i++) {
  totalSubsets = (totalSubsets * 2) % mod;
}
```

If trying to bitshift a number by a large amount in **Java**, you will need to cast to `long` FIRST

```java
// INCORRECT/INVALID
int dp(int i, int charMask, boolean canChange) {
  long key = (i << 27) | (charMask << 1) | (canChange ? 1 : 0);
}

// VALID
int dp(int i, int charMask, boolean canChange) {
  long key = ((long) i << 27) | ((long) charMask << 1) | (canChange ? 1 : 0);
}
```

## Check if a Number is a Power of 2

> `(x & (x - 1)) == 0`

```
1000 == 8
0111 == 7
---- &
0000
```

A power of two in binary form has ONLY ONE MSB

A number one less than a power of 2 has all bits except for the MSB set to 1

Hence bitwise ANDing both should give zero (0)

```java
if (num & (num - 1) == 0) {
  System.out.println(num + " is a power of 2")
}
```

## Bit Manipulation

Examples

- 3007.maximum-number-that-sum-of-the-prices-is-less-than-or-equal-to-k

### Multiply by 2

**`(num << 1)`**

```java
int a = 5;
int b = (a << 1); // b = 10
```

### Divide by 2

**`(num >> 1)`**

```java
int a = 10;
int b = (a >> 1); // b = 5
```

### Bit Shifting

| Operator | Name                 | Fills vacated bits with                           | Effect on int                                              |
| -------- | -------------------- | ------------------------------------------------- | ---------------------------------------------------------- |
| `<<`     | left shift           | 0                                                 | multiplies by 2n2n                                         |
| `>>`     | signed right shift   | the sign bit (0 for non-negative, 1 for negative) | divides by 2n2n, rounding toward −∞−∞ — **preserves sign** |
| `>>>`    | unsigned right shift | always 0                                          | divides by 2n2n as if the value were unsigned              |

```java
int a =  16;  // binary ...0001_0000
int b = -16;  // binary ...1111_0000 (two's complement)

a >>  2       //   4   (0000_0100)
a >>> 2       //   4   (same, positive)

b >>  2       //  -4   (sign-preserving arithmetic shift)
b >>> 2       // 1073741820  (high bits filled with 0s)
```

## Bitmask

Note we can only use bitmask if there are `<= 32` or `<= 64` elements

- `int == 32 bit`
- `long == 64 bit`

### Bitmask With All N Bits Set To 1

To get a bitmask where all `n` bits are set to `1` use:

```java
int finalBitmask = (1 << n) - 1;
```

Example

```java
(1 << 5) = 32;
// 0010 0000
(1 << 5) - 1 = 31;
// 0001 1111
```

### Check if the i'th bit is set (to 1) in the binary form of the given number

```cpp
if (num & (1 << i)) {
  // ...
}
```

```java
if ((num & (1 << i)) != 0) {
  // ...
}
```

```java
if ((num & (1 << i)) > 0) {
  // ...
}
```

**Note: CANNOT do `if ((num & (1 << i)) == 1)`, since the result of the `AND &` operation may NOT be `1`** (common cause of errors)

Solution: Use `if ((num & (1 << i)) != 0)` or `if ((num & (1 << i)) > 0)` instead

Explanation:

- When you do `num & (1 << i)`, the result is either `0` (if the i'th bit is not set) or a power of two (e.g. `2^i`) if the i'th bit is set

Example: If `i = 3`, then `(1 << 3) = 8`, and if the 3rd bit is set in `num` then `(num & (1 << 3)) = 8` and NOT `1`

- Therefore, checking `(num & (1 << i)) == 1` only works if `i == 0` (common source of errors/bugs)
- For other values of `i`, you should check `!= 0` or `> 0` instead

```java
if ((num & (1 << i)) != 0) {
  // ...
}
```

```java
if ((num & (1 << i)) > 0) {
  // ...
}
```

### Count the Number of Bits Set to 1 using Builtin Library

```java
int numBitsSet = Integer.bitCount(currMask);
```

```cpp
// int numBitsSet = std::popcount(currMask); // C++20
int numBitsSet = __builtin_popcount(currMask);
```

```java
int numBitsSet = 0;
while (currMask > 0) {
  numBitsSet += ((currMask & 1) == 1) ? 1 : 0;
  currMask >> 1; // Divide currMask by 2
}
```

### Set i'th bit

Note `int y = (x | (1 << n))` sets the `n'th` bit of the number `x` to `1`

```java
// Modify "mask"
mask |= (1 << i);

// Create NEW mask to be passed as parameter
dp(mask | (1 << i));
```

### Unset i'th bit

```java
mask &= ~(1 << i);
```

### Flip i'th bit

```java
mask ^= (1 << i);
```

### XOR (`^`)

If the XOR operation returns a non-zero value, it means `nums[i]` and `nums[j]` are DIFFERENT values

```java
// Below are EQUIVALENT
if ((nums[i] ^ nums[j]) != 0) {

}

if (nums[i] != nums[j]) {

}
```

```cpp
// Below are EQUIVALENT
if (nums[i] ^ nums[j]) {

}

if (nums[i] != nums[j]) {

}
```

#### Keeping track of Parity (Odd/Even)

`0 == even` number of times a character has occurred

`1 == odd` number of times a character has occurred

We switch between 0 and 1 with the XOR operation `((0 ^ 1) == 1 && (1 ^ 1) == 0)`

See: `2791.count-paths-that-can-form-a-palindrome-in-a-tree`

#### Unique Element Detection

Bitwise `XOR` is used to find the unique number in an array where all numbers except one are present twice

This is because the XOR of all elements gives us an odd occurring element

A property of XOR is that the XOR of a number with itself is 0, and the XOR of a number with 0 is the number itself

So, if we XOR all the elements, we'll end up with the element that appears an odd number of times

```java
class Solution {
  public int findUniqueElement(int[] nums) {
    int result = 0;
    // XOR all elements together
    for (int num : nums) {
      result ^= num;
    }
    return result;
  }

  public static void main(String[] args) {
    Solution solution = new Solution();
    // Example 1: [2, 1, 3, 2, 3], 1 appears once, others appear twice
    int[] nums1 = { 2, 1, 3, 2, 3 };
    System.out.println("Unique element: " + solution.findUniqueElement(nums1)); // Output: 1
    // Example 3: [7, 7, 8, 8, 9], 9 appears once, others appear twice
    int[] nums2 = { 7, 7, 8, 8, 9 };
    System.out.println("Unique element: " + solution.findUniqueElement(nums2)); // Output: 9
  }
}
```

#### Flipping Bits

XOR with 1 is often used to flip bits in a bitmask

This is because `(1 ^ 1) = 0` (flips 1 to 0) and `(0 ^ 1) = 1` (flips 0 to 1)

For example, if you want to flip the i'th bit in a number `n`, you can use the operation `n ^= (1 << i)`

#### Swapping Numbers

XOR can be used to swap two numbers without the need for a temporary variable

The sequence of operations is

```java
x ^= y;
y ^= x;
x ^= y;
```

After these operations, the original value of x is now in y and vice versa

```java
// mask = 10010
// j = 1
// prevMask = 10000
int prevMask = mask - (1 << j);
int prevMask = mask ^ (1 << j);

// 10010 mask
// 00010 (1 << j)
// ----- ^
// 10000 prevMask

int mask -= (1 << j);
int mask ^= (1 << j);
```

The following code are EQUIVALENT

```java
int newMask = mask - (1 << i);
int newMask = mask ^ (1 << i);
```

#### Toggling Parity

See: 3201.find-the-maximum-length-of-valid-subsequence-i

```java
// V1
reqForZeroOne = 1 - reqForZeroOne;
// V2
reqForZeroOne = remainder == 1 ? 0 : 1;
// V3
reqForZeroOne ^= 1;
```

# BFS

Use **`queue`**

2 Methods

1. Store numIterations in global variable
2. Store numIterations inside queue element

```java
// Set up "graph" + "visitedSet"
Queue<int[]> q = new ArrayDeque<>();
// Offer initial state onto queue { x, y, cost, numSteps }
q.offer(new int[] {0, 0, 0, 0});
// BFS (expand all elements in queue)
int numSteps = 0;
while (!q.isEmpty()) {
  int[] curr = q.poll();
  int x = curr[0];
  int y = curr[1];
  int currCost = curr[2];
  int numSteps = curr[3];
  // Expand to neighbours
  for (int[] nei : graph.getOrDefault(curr[0], Collections.emptyList())) {
    if (!visited) {
      q.offer(new int[] { nei[0], nei[1], currCost + nei[2], numSteps++ });
    }
  }
}
```

```java
// Set up "graph" + "visitedSet"
Queue<int[]> q = new ArrayDeque<>();
// Offer initial state onto queue { x, y, cost }
q.offer(new int[] {0, 0, 0});
// BFS (expand all elements in queue)
int numSteps = 0;
while (!q.isEmpty()) {
  int qSize = q.size();
  for (int i = 0; i < qSize; i++) {
    int[] curr = q.poll();
    // Expand to neighbours
    for (int[] nei : graph.getOrDefault(curr[0], Collections.emptyList())) {
      if (!visited) {
        q.offer(new int[] { nei[0], nei[1], numSteps });
      }
    }
  }
  numSteps++;
}
```

## Find Nodes in Cycle

Continuously trim leaf nodes(nodes with indegree == 1) until you can't

- Push leaf nodes (nodes with indegree == 1) onto queue
- Poll from queue and decrease indegree of neighbours and offer onto queue if neighbour indegree == 1
- Repeat above

Example Questions

- 2204.distance-to-a-cycle-in-undirected-graph.java

## Giving Unique ID to Each Subtree (Finding Duplicate Subtrees)

- Use `String` to create triplet of `dfs(left) + "," + currNode.val + dfs(right)` (returning `0` when `currNode == null`)
- Use 2 `HashMaps`
  - "tripletToID" which maps above string representation to a `tripletToID.size()` number (id). Note: The trick is to use the size of the hashmap as the ID (size of hashmap == id)
  - "cnt" which maps the **id** to an occurence count
- See: 652.find-duplicate-subtrees

```java
class Solution {
  List<TreeNode> result;
  Map<Integer, Integer> cnt;
  Map<String, Integer> tripletToID;

  public List<TreeNode> findDuplicateSubtrees(TreeNode root) {
    this.result = new ArrayList<>();
    this.cnt = new HashMap<>();
    this.tripletToID = new HashMap<>();
    dfs(root);
    return result;
  }

  public int dfs(TreeNode currNode) {
    if (currNode == null) {
      return 0;
    }
    String triplet = dfs(currNode.left) + "," + currNode.val + "," + dfs(currNode.right);
    if (!tripletToID.containsKey(triplet)) {
      tripletToID.put(triplet, tripletToID.size() + 1);
    }
    int id = tripletToID.get(triplet);
    cnt.put(id, cnt.getOrDefault(id, 0) + 1);
    if (cnt.get(id) == 2) {
      result.add(currNode);
    }
    return id;
  }
}
```

# Binary Search

See binary-search.java

Interesting application to find "exact" number

- `lnt-all/848.minimize-max-distance-to-gas-station`
- `lnt-all/617.maximum-average-subarray-ii`

## lee215's binary search template

Note: Ensure `right` is 1 index AFTER maximum, e.g. `nums.length` and NOT `nums.length - 1`

## Lower Bound

Lower-bound search finds/returns FIRST index where condition becomes TRUE (**find first index where a value is greater than or equal to the target**)

```java
int left = 0;
int right = nums.length; // right is an EXCLUSIVE upper bound (index, not value) - keep it as nums.length
while (left < right) {
  // int mid = (left + right) >>> 1;
  int mid = left + (right - left) / 2;
  if (condition(nums[mid])) {  // e.g. nums[mid] >= k
    right = mid;               // mid COULD be the answer (first true), keep it - search [left, mid]
  } else {
    left = mid + 1;            // mid is NOT the answer (already false), exclude it - search [mid+1, right]
  }
}
return left == nums.length ? -1 : left; // return FIRST index where condition is TRUE, or nums.length if none
// return left;
```

## Upper Bound

Upper-bound search finds/returns FIRST index where the condition becomes FALSE (**finds first index where a value greater than the target appears**)

```java
int left = 0, right = nums.length;
while (left < right) {
  int mid = left + (right - left) / 2;
  if (condition(nums[mid])) {  // e.g. nums[mid] <= k
    left = mid + 1;            // mid is NOT the answer, exclude it
  } else {
    right = mid;               // mid COULD be the answer, keep it
  }
}
return left;                   // return FIRST index where condition is FALSE, or nums.length if ALL are true (no element > k)
// return (left - 1)           // To find LAST index where is condition is TRUE
```

To find LAST index where is condition is TRUE use `return left - 1`

## Epsilon

See

- 2137.pour-water-between-buckets-to-make-water-levels-equal
- 644.maximum-average-subarray-ii (Binary Search + Epsilon + Sliding Window)

```java
class Solution {
  int[] buckets;
  int loss;

  public double equalizeWater(int[] buckets, int loss) {
    this.buckets = buckets;
    this.loss = loss;
    double l = 0, r = Arrays.stream(buckets).max().getAsInt();
    while (r - l > 1e-5) {
      double mid = l + (r - l) / 2;
      if (check(mid)) {
        l = mid + 1;
      } else {
        r = mid;
      }
    }
    return l - 1;
  }

  private boolean check(double v) {
    double a = 0;
    double b = 0;
    for (int bucketVol : buckets) {
      if (bucketVol > v) {
        a += bucketVol - v; // pour "bucketVol - v" gallons out of currBucket since it has volume > v
      } else {
        // currBucket needs "v - bucketVol" gallons of water, but due to loss, we need to pour out more than that
        // Let k = amount of water poured into currBucket but due to loss only (100 - loss)% of k will be received by the currBucket
        // (100 - loss)% of k = v - bucketVol
        // (100 - loss)/100 * k = v - bucketVol
        // k = (v - bucketVol) * 100 / (100 - loss);
        b += (v - bucketVol) * 100 / (100 - loss);
      }
    }
    return a >= b;
  }
}
```

## `Arrays.binarySearch`

index of the search key, if it is contained in the array; otherwise, (-(insertion point) - 1). The insertion point is defined as the point at which the key would be inserted into the array: the index of the first element greater than the key, or a.length if all elements in the array are less than the specified key. Note that this guarantees that the return value will be >= 0 if and only if the key is found.

`Arrays.binarySearch` returns `(-(insertion point) - 1)` which the negative value of the **`index of the first element greater than the key`**

```java
// nums = [0, 5, 10]
int i = Arrays.binarySearch(nums, 7)
i = -3

// i = (-insertionPoint) - 1
// insertionPoint = - i - 1
// insertionPoint = -(-3) - 1 = 3 - 1 = 2
// insertionPoint = 3 - 1
// insertionPoint = 2
```

See 911.online-election

# Binary Search Tree (BST)

## Info

- Height of "balanced" binary search tree (bst) with `N` nodes is `log(N)`
- Worst case height of bst tree is `N` (just a single linked-list)

```cpp
// Total number of nodes in  bst (binary search tree) == edges.size() + 1;
int n = edges.size() + 1;

// Total number of edges in bst (binary search tree) == n - 1; [where n = number of nodes in tree]
int e = n - 1;
```

Fact 1: Inorder traversal of BST is an array sorted in ascending order

- To compute inorder traversal follow the direction Left -> Node -> Right

```java
public LinkedList<Integer> inorder(TreeNode root, LinkedList<Integer> arr) {
  if (root == null) {
    return arr;
  }
  inorder(root.left, arr);
  arr.add(root.val);
  inorder(root.right, arr);
  return arr;
}
```

Fact 2: Successor = "after node", the next node in the inorder traversal, or the smallest node after currNode

- To find a successor, go to the right once and then as many times to the left as you could

```java
public TreeNode getSuccessor(TreeNode root) {
  root = root.right;
  while (root.left != null) {
    root = root.left;
  }
  return root;
}
```

Fact 3: Predecessor = "before node", i.e. the previous node in the inorder traversal, or the largest node before the currNode

- To find a predecessor, go to the left once and then as many times to the right as you could

```java
public TreeNode getPredecessor(TreeNode root) {
  root = root.left;
  while (root.right != null) {
    root = root.right;
  }
  return root;
}
```

## Code

**`int[] dfs(int currNode, int parentNode) {}`**

- Return info containing `{ result_including_currNode, result_from_max_child_excluding_currNode }`

See 3004.maximum-subtree-of-the-same-color

```java
class Solution {
  // List<Integer>[] graph = new List[n];
  Map<Integer, List<Integer>> graph = new HashMap<>();
  int[] colors;

  int question(int[][] edges, int colors) {
    // for (int i = 0; i < n; i++) {
    //   graph[i] = new ArrayList<>();
    // }
    // for (int[] edge : edges) {
    //   graph[edge[0]].add(edge[1]);
    //   graph[edge[1]].add(edge[0]);
    // }
    for (int[] edge : edges) {
      graph.computeIfAbsent(edge[0], f -> new ArrayList<>()).add(edge[1]);
      graph.computeIfAbsent(edge[1], f -> new ArrayList<>()).add(edge[0]);
    }
    return dfs(0, -1)[1];
  }

  // int dfs(int currNode, int parentNode) {
  int[] dfs(int currNode, int prevNode) {
    // Initialise other state variables here
    int countFromCurrNode = 1; // Note: This INCLUDES currNode
    int countFromMaxChild = 0; // Note: This EXCLUDES currNode
    for (int nei : graph.getOrDefault(currNode, Collections.emptyList())) {
      if (nei == prevNode) {
        continue;
      }
      int[] tmp = dfs(nei, currNode);
      // Check nei and currNode have same color
      if (colors[nei] == colors[currNode] && countFromCurrNode != -1) {
        countFromCurrNode += tmp[0];
      // If one of currNode's children/subtrees have different color then currNode does NOT satisfy rule of "every node in its subtree being the same color"
      } else {
        countFromCurrNode = -1;
      }
      countFromMaxChild = Math.max(countFromMaxChild, tmp[1]);
    }
    return new int[] { countFromCurrNode, Math.max(countFromCurrNode, countFromMaxChild) };
  }
}
```

## Lowest Common Ancestor (LCA) - Binary Lifting/Binary Jumping

Let `G` be a tree. For every query of the form `(u, v)` we want to find the lowest common ancestor of the nodes `u` and `v`, i.e. we want to find a node `w` that lies on the path from `u` to the root node, that lies on the path from `v` to the root node, and if there are multiple nodes we pick the one that is farthest away from the root node. In other words the desired node `w` is the lowest ancestor of `u` and `v` . In particular if `u` is an ancestor of `v`, then `u` is their lowest common ancestor.

The algorithm described in this article will need `O(Nlog_2(N))` for preprocessing the tree, and then `O(log_2(N))` for each LCA query.

### Algorithm

For each node we will precompute its ancestor above them, its ancestor two nodes above, its ancestor four above, etc. Let's store them in the array `up`, i.e. `up[i][j]` is the `2^j`-th ancestor above the node i with `i=1...N`, `j=0...ceil(log_2(N))`. This information allows us to jump from any node to any ancestor above it in `O(log_2(N))` time. We can compute this array using a DFS traversal of the tree.

For each node we will also remember the time of the first visit of this node (i.e. the time when the DFS discovers the node), and the time when we left it (i.e. after we visited all children and exit the DFS function). We can use this information to determine in constant time if a node is an ancestor of another node.

Suppose now we received a query `(u, v)` . We can immediately check whether one node is the ancestor of the other. In this case this node is already the LCA. If `u` is NOT the ancestor of `v`, and `v` NOT the ancestor of `u`, we climb the ancestors of `u` until we find the highest (i.e. closest to the root) node, which is not an ancestor of `v` (i.e. a node `x`, such that `x` is NOT an ancestor of `v`, but `up[x][0]` is). We can find this node `x` in `O(log_2(N))` time using the array `up`.

We will describe this process in more detail. Let `L = ceil(log_2(N))`. Suppose first that `i = L`. If `up[u][i]` is NOT an ancestor of `v`, then we can assign `u = up[u][i]` and decrement `i`. If `up[u][i]` is an ancestor, then we just decrement `i`. Clearly after doing this for all non-negative `i` the node `u` will be the desired node (i.e.` u` is still NOT an ancestor of `v`, but `up[u][0]` is).

Now, obviously, the answer to LCA will be `up[u][0]` (i.e. the smallest node among the ancestors of the node `u`, which is also an ancestor of `v`)

So answering a LCA query will iterate `i` from` ceil(log_2(N))` to `0` and checks in each iteration if one node is the ancestor of the other. Consequently each query can be answered in O(log_2(N)).

### Algorithm 2

Binary Lifting solves the problem of "finding the k'th ancestor of a node in log_2(N) time"

#### Pre-Processing

We will need to store `2^(x)'th` ancestor for each node. Let us store this information in a table `ancestor`. The dimensions of this table are `N * log_2(N)`. Here is what each entry in this table represents

```tex
ancestor[i][x] -> 2^(x)'th parent of node i
```

Note that since the first ancestor of any node is its OWN parent we can write `ancestor[i][0] = parent[i]` for each node `i`. Now to fill the remaining entries we can follow the following recursive relation

```tex
ancestor[n][x] = ancestor[ancestor[n][x-1]][x-1]
```

The idea behind is is `2^n == 2^(n - 1) + 2^(n - 1) == 2 * 2^(n - 1) == 2^(1 + (n - 1)) == 2^n`

To reach the `2^x'th` ancestor we can make 2 jumps of size `2^(x-1)`. Since `2^(x-1) + 2^(x-1) == 2 * 2^(x-1) == 2^(1 + x-1) == 2^(x)`, we will ultimately reach the required ancestor. Thus we have all the required knowledge for performing the pre-processing step.

```java
class Solution {
  int[][] ancestor;

  public int lca(int[] parent, int k) {
    int n = parent.length;
    int maxBitColumnLen = (int) Math.ceil(Math.log(k) / Math.log(2));
    this.ancestor = new int[n][maxBitColumnLen + 1];
    for (int i = 0; i < n; i++) {
      ancestor[i][0] = parent[i];
    }
    // We can NOT go up from root
    // for (int x = 1; x <= maxBitColumnLen; x++) {
    //   ancestor[root][x] = root;
    // }
    for (int x = 1; x <= maxBitColumnLen; x++) {
      for (int i = 0; i < n; i++) {
        // if (i == root) { continue; }
        // Make TWO jumps worth "x-1"
        ancestor[i][x] = ancestor[ancestor[i][x-1]][x-1];
      }
    }
  }
}
```

#### Query Resolution

The idea is to express/construct `k` as the sum of the powers of `2` (i.e. jumping to the powers of `2` to construct `k`).

We will then move up the tree following these powers of `2`.

```java
class Solution {
  int[][] ancestor;
  int maxBitColumnLen;

  public int lca(int[] parent, long k) {
    int n = parent.length;
    this.maxBitColumnLen = (int) Math.ceil(Math.log(k) / Math.log(2));
    this.ancestor = new int[n][maxBitColumnLen + 1];
    for (int i = 0; i < n; i++) {
      ancestor[i][0] = parent[i];
    }
    // We can NOT go up from root
    // for (int x = 1; x <= maxBitColumnLen; x++) {
    //   ancestor[root][x] = root;
    // }
    for (int x = 1; x <= maxBitColumnLen; x++) {
      for (int i = 0; i < n; i++) {
        // if (i == root) { continue; }
        // Make TWO jumps worth "x-1"
        ancestor[i][x] = ancestor[ancestor[i][x-1]][x-1];
      }
    }
  }

  int solveQuery(int node, long k) {
    // for (int x = 1; x <= maxBitColumnLen; x++) {
    for (int x = maxBitColumnLen; x >= 0; x--) {
      // Checking if 2^i is present in binary representation of k
      if ((k & (1L << x)) != 0) {
        // Move up to (2^x)th ancestor
        node = ancestor[node][x];
      }
    }
    return node;
  }
}
```

### Implementation

```cpp
#include <bits/stdc++.h>

class Solution {
public:
  std::vector<int> parent; // Assuming "parent" is given in question
  std::vector<std::vector<int>> ancestor;

  int main() {
    int n;
    std::cin >> n; // n is the number of nodes numbered 0 to n-1
    int maxBitColumnLen = std::log2(n);
    this->parent.assign(n, 0);
    this->ancestor.assign(n, std::vector<int>(maxBitColumnLen + 1, 0));
    // Assuming node 0 is the root of the tree
    parent[0] = 0;
    // Assuming next n lines contain edges in format: parent_node, child_node
    for (int i = 0; i < n; i++) {
      int par, child;
      std::cin >> par >> child;
      parent[child] = par;
    }
    for (int i = 0; i < n; i++) {
      ancestor[i][0] = parent[i];
    }
    for (int x = 1; x <= maxBitColumnLen + 1; x++) {
      for (int i = 0; i < n; i++) {
        ancestor[i][x] = ancestor[ancestor[i][x - 1]][x - 1];
      }
    }
    int numQueries;
    std::cin >> numQueries;
    while (numQueries-- > 0) {
      int currNode, k;
      std::cin >> currNode >> k;
      for (int i = maxBitColumnLen; i >= 0; i--) {
        if (k & (1 << i)) {
          currNode = ancestor[currNode][i];
        }
      }
      std::cout << currNode << "\n";
    }
  }
};
```

```cpp
#include <bits/stdc++.h>

class Solution {
public:
  int n;
  int l;
  std::vector<std::vector<int>> graph; // Assume graph is created beforehand
  int timer;
  std::vector<int> tin;
  std::vector<int> tout;
  std::vector<std::vector<int>> up; // up == ancestorDP

  void dfs(int v, int parent) {
    tin[v] = ++timer;
    up[v][0] = parent;
    for (int i = 1; i <= l; i++) {
      up[v][i] = up[up[v][i - 1]][i - 1];
    }
    for (int nei : graph[v]) {
      if (nei != parent) {
        dfs(nei, v);
      }
    }
    tout[v] = ++timer;
  }

  bool isAncestor(int u, int v) {
    return tin[u] <= tin[v] && tout[u] >= tout[v];
  }

  int getLCA(int u, int v) {
    if (isAncestor(u, v)) {
      return u;
    }
    if (isAncestor(v, u)) {
      return v;
    }
    for (int i = l; i >= 0; i--) {
      if (!isAncestor(up[u][i], v)) {
        u = up[u][i];
      }
    }
    return up[u][0];
  }

  void preprocess(int root, int n) {
    this->tin.resize(n);
    this->tout.resize(n);
    this->timer = 0;
    this->l = std::ceil(std::log2(n));
    // this->up.resize(n, std::vector<int>(l + 1));
    this->up.assign(n, std::vector<int>(l + 1));
    dfs(root, root); // Careful to NOT do dfs(root, -1);
  }
};
```

**Resources**

[Resource 1](https://cp-algorithms.com/graph/lca_binary_lifting.html)
[Resource 2](https://leetcode.com/discuss/study-guide/4299594/Binary-Lifting-Technique-A-Beginners-Guide/)
[Resource 3](https://medium.com/@the_infinity/binary-lifting-and-its-applications-b11729889c2f)

**Examples**

- 2846.minimum-edge-weight-equilibrium-queries-in-a-tree
  - Note: Also includes "weight"
- 2836.maximize-value-of-function-in-a-ball-passing-game
  - Note: Interesting implementation of "successors" INSTEAD OF "ancestors"

## DFS Re-Rooting

Rerooting = At each `dfs(currNode, parentNode, parentDist)` call, we treat `currNode` as the `rootNode` and compare `Math.max(maxDistUpToCurrNode, maxDistFromCurrNodeOnwards)`

The trick with rerooting is that at `currNode`, we have the max distance UP TO `currNode` (parentDist) which is comprised of = (furthest distance from `parentNode` to any other child EXCEPT `currNode + dist from parentNode to currNode`).

Then we compare that with the max distance from currNode ONWARDS (i.e. max dist from currNode to any other child in its subtree) to find the maximum path distance FROM currNode.

```
          ...
          \
            ...
           /
          x
        /   \
      y      z
     /        \
  ...          ...
     \          \
      ...        ...
```

Note: The purpose of storing the 2nd maximum path distance from a node `x` is because when we `dfs()` to one of node x's children (say node `z`), if node `z` is part of the farthest path distance from node `x`, we need to use the 2nd maximum path distance of node `y` to compare with node x's `parentDist` to create `parentDist` for node `z` dfs() call.

See 3241.time-taken-to-mark-all-nodes

```java
dfsReRoot(currNode = x, parentNode = ..., maxDistUpToCurrNode = ...) {
  for (int[] neiInfo : graph[currNode]) {
    int neiNode = neiInfo[0];
    int weight = neiInfo[1];
    if (neiNode == parentNode) {
      continue;
    }
    // We are calculating maxDistUpToCurrNode for the NEXT dfs()call to neiNode, hence neiNode CANNOT be part of the maximum path distance sum
    int maxDistFromCurrNodeExcludingNeiNode = (maxDist1[currNode] == weight + maxDist1[nei]) ? maxDist2[currNode] : maxDist1[currNode];
    dfsReRoot(neiNode, currNode, weight + std::max(maxDistUpToCurrNode, maxDistFromCurrNodeExcludingNeiNode));
  }
}
```

# Common Causes of Errors

> **Always check that indexes/indices are valid BEFORE using them**

```java
int dp(int i, int j) {
  // ORDER matters
  if (i < 0 || j < 0 || i >= grid.length || j >= grid[0].length || grid[i][j] == 0) {
    return -1;
  }
}
```

> **Need to WRAP bitwise operations `&`, `|`, `^`, `~` in EXTRA set of BRACKETS**

Bitwise Operators (`&`, `|`, `~`, `^`) have **LOWER** precedence than boolean comparison operators (`!=`, `==`, `>`, `>=`, `<`, `<=`)
so will always need to **wrap the bitwise/binary expression in NESTED brackets/parentheses BEFORE performing a boolean comparison**
(common source of errors/bugs)

```java
// INCORRECT/INVALID
if (mask & (1 << i) != 0) { ... }
if (mask & (1 << i) > 0) { ... }

// Valid
if ((mask & (1 << i)) != 0) { ... }
if ((mask & (1 << i)) > 0) { ... }
```

WITHOUT parentheses, this expression would be evaluated as:

```java
if (mask & ((1 << i) != 0)) { ... }
if (mask & ((1 << i) > 0)) { ... }
```

> **Need to WRAP ternary expression `(booleanExp ? ifTrueExp : ifFalseExp)` in EXTRA set of BRACKETS**

Consider the following expression:

```java
int a = 1;
int b = 2;
int c = 3;
int result = a + b > c ? b : c; // INVALID
int result = a + (b > c ? b : c); // Valid
```

WITHOUT parentheses, this expression would be evaluated as:

```java
int result = (a + b) > c ? b : c;
```

However, we intend to use the ternary operator first so we will NEED to use parentheses:

```java
int result = a + (b > c ? b : c);
```

In this case, the ternary operation `b > c ? b : c` is evaluated FIRST. Since b (10) is not greater than c (15), the result of the ternary operation is c (15). Then, a (5) is added to 15, resulting in 20.

> **Need to ADD modulus to result BEFORE taking modulus**

```java
// INCORRECT/INVALID
// long result = dp(0, 30) % mod;

// Correct/Valid
long result = (dp(0, 30) + mod) % mod;
```

# Cumulative Sum (Line Sweep)

```java
int[] nums = {1, 2, 3, 4, 5}
int n = nums.length;
int[] cumulativeSum = new int[n];
cumulativeSum[0] = nums[0];
for (int i = 1; i < n; i++) {
  cumulativeSum[i] = cumulativeSum[i - 1] + nums[i];
}
```

# Custom Implementations

## Power / Binary Exponentian

```cpp
class Solution {
public:
  long long mod = 1'000'000'007;

  // Usage: pow(2, 10); == 2^10
  long long pow(long long num, long long n) {
    long long result = 1;
    while (n > 0) {
      if ((n & 1) > 0) {
        result = (result * num) % mod;
      }
      num = (num * num) % mod;
      n = n / 2; // n >>= 1;
    }
    return result;
  }
};
```

- Examples
  - 1109.corporate-flight-bookings (interesting application)

# Data Types

| Types        | `int`                     | `long long`               | `double`                                                          | `bool`                     | `char`                  |
| ------------ | ------------------------- | ------------------------- | ----------------------------------------------------------------- | -------------------------- | ----------------------- |
| Description  | 32-bit integer            | 64-bit integer            | Double-Precision Float                                            | `true/false` value`        | 8-bit character         |
| Size (bytes) | 4                         | 8                         | 8                                                                 | 1                          | 1                       |
| Range        | `-2^(31)` to `2^(31) - 1` | `-2^(63)` to` 2^(63) - 1` | `-1.7E+308` to `1.7E+308` (`-1.7 * 10^(308)` to `1.7 * 10^(308)`) | 0 or 1 (`true` or `false`) | `-2^(7)` to `2^(7) - 1` |

The normal/typical 32-bit integer data type (`int` in C++ and Java) supports values between `-2147483648` and `2147483647` (roughly `+- 2 * 10^(9)`)

## Floating Point Numbers

Floating point numbers are like the computer equivalent of scientific notation

Why floating point numbers can support/represent larger ranges than `long`:

- Floating point numbers trade precision for higher ranges
- The mass of the earth is `5.972e+27` grams
  - `5.972e+27` only takes up 9 characters, while `5972000000000000000000000000` takes up 28 characters

### Double Precision/Floating Point Precision Loss

Always be careful when performing operations using floating point types such as `double` due to rounding errors

If calling `Math.ceil()` on the result of floating point calculation, then we need to **subtract** an epsilon value **BEFORE** calling `Math.ceil()`

- This is because if `1/3 + 2/3 == 1.000000000001`, then `Math.ceil()` will give `2` instead of `1`

See: 1883.minimum-skips-to-arrive-at-meeting-on-time

```java
double sum = 0.0;
for (int i = 0; i < 3000; i++) {
  sum += (10.0 / 3.0);
}
// Expected sum == 10000 however actual output == 10000.000000000031
System.out.println(sum);
```

```java
double lo = *(std::min_element(array, array + arraySize));
double hi = *(std::max_element(array, array + arraySize));
double epsilon = 1e-6 // 1e-5; also works
// Binary Search
while (lo + epsilon < hi) { // while (lo + 1e-6 < hi) {
  //...
}

```

# Dynamic Programming

## Top Down vs Bottom Up

The space complexity of a Bottom Up approach will typically be lower than a Top Down approach, since it does NOT need to store the full recursive call stack

The time complexities of BOTH Bottom Up and Top Down approaches will be similar

```java
public class DynamicProgramming2D {

  // ------------------------- Top Down (Memoisation) -------------------------
  // Typically called with starting indices (0,0) and a memo array filled with sentinel values.
  public int topDown(int[][] grid, int i, int j, int[][] memo) {
    int m = grid.length;
    int n = grid[0].length;
    // Base case: reached bottom-right corner
    if (i == m - 1 && j == n - 1) {
      return grid[i][j];
    }
    // Out of bounds (if the problem allows only down/right moves)
    if (i >= m || j >= n) {
      return Integer.MAX_VALUE; // or appropriate sentinel
    }
    // Check memo
    if (memo[i][j] != -1) {
      return memo[i][j];
    }
    // Compute value from subproblems (example: min of down and right)
    int down = topDown(grid, i + 1, j, memo);
    int right = topDown(grid, i, j + 1, memo);
    // Combine results (specific recurrence goes here)
    return memo[i][j] = grid[i][j] + Math.min(down, right);
  }

  // ------------------------- Bottom Up (Tabulation) -------------------------
  // Fills a 2D table from bottom-right to top-left.
  public int bottomUp(int[][] grid) {
    int m = grid.length;
    int n = grid[0].length;

    // dp[i][j] = min path sum from (i,j) to (m-1,n-1)
    // We use size (m+1) x (n+1) for padding.
    int[][] dp = new int[m + 1][n + 1];

    // Initialize the last row and last column (the padding beyond the grid)
    // with a large value, because from there you cannot move into the grid.
    for (int i = 0; i <= m; i++) {
      dp[i][n] = Integer.MAX_VALUE; // column n is out of bounds
    }
    for (int j = 0; j <= n; j++) {
      dp[m][j] = Integer.MAX_VALUE; // row m is out of bounds
    }

    // Special case: the cell just to the right or below the bottom-right corner
    // must be 0 because moving from (m-1,n-1) to either of those is like "stopping".
    // Actually, we need dp[m-1][n] or dp[m][n-1] to be 0 when we are at (m-1,n-1).
    // A common trick is to set one of them to 0 and the other to INF, or handle the base directly.
    // Here we handle the bottom-right cell explicitly after filling.

    // Fill the table from bottom-right to top-left
    for (int i = m - 1; i >= 0; i--) {
      for (int j = n - 1; j >= 0; j--) {
        if (i == m - 1 && j == n - 1) {
          dp[i][j] = grid[i][j];
        } else {
          int down = dp[i + 1][j];
          int right = dp[i][j + 1];
          dp[i][j] = grid[i][j] + Math.min(down, right);
        }
      }
    }

    return dp[0][0];
  }

  // ------------------------------ Example Usage ------------------------------
  public static void main(String[] args) {
    int[][] grid = {
      { 1, 3, 1 },
      { 1, 5, 1 },
      { 4, 2, 1 }
    };

    DynamicProgramming2D solver = new DynamicProgramming2D();

    // Top-down: initialize memo with -1
    int m = grid.length, n = grid[0].length;
    int[][] memo = new int[m][n];
    for (int i = 0; i < m; i++)
      java.util.Arrays.fill(memo[i], -1);

    int resultTopDown = solver.topDown(grid, 0, 0, memo);
    int resultBottomUp = solver.bottomUp(grid);

    System.out.println("Top-down result: " + resultTopDown);
    System.out.println("Bottom-up result: " + resultBottomUp);
  }
}
```

### Bottom Up

Bottom Up goes from `Bottom-Right` to `Top-Left`

Each Bottom Up call looks at the cells to the RIGHT and BELOW it

```
     col0  col1  col2  col3  col4
row0  ● ← ● ← ● ← ● ← ●
      ↑   ↑   ↑   ↑   ↑
row1  ● ← ● ← ● ← ● ← ●
      ↑   ↑   ↑   ↑   ↑
row2  ● ← ● ← ● ← ● ← ●
      ↑   ↑   ↑   ↑   ↑
row3  ● ← ● ← ● ← ● ← ●
      ↑   ↑   ↑   ↑   ↑
row4  ●   ●   ●   ●   ●   (base cases along bottom and right edges)
```

### Top Down

Top Down is essentially dfs with memoisation

```
     col0  col1  col2  col3  col4
row0  • →   →    →    →    →      (calls move right and down)
row1  ↓     ↘    ↘    ↘    ↘
row2  ↓     ↓    ↘    ↘    ↘
row3  ↓     ↓    ↓    ↘    ↘
row4  ↓     ↓    ↓    ↓    •      ← base cases reached
```

## Global Variables

**Java**

- Can do `this.nums = nums`

```java
class Solution {
  private static final int INF = Integer.MAX_VALUE / 2;

  private int m;
  private int n;
  private int target;
  private int[] houses;
  private int[][] cost;
  private int[][][] memo;

  public int minCost(int[] houses, int[][] cost, int m, int n, int target) {
    this.houses = houses;
    this.cost = cost;
    this.m = m;
    this.n = n;
    this.target = target;
    // memo[i][prevColor][numNeighbourhoods]
    // prevColor = 0 means no previous color yet
    memo = new int[m][n + 1][target + 1];
    for (int[][] d2 : memo) {
      for (int[] d1 : d2) {
        Arrays.fill(d1, -1);
      }
    }
    int result = dp(0, 0, 0);
    return result >= INF ? -1 : result;
  }

  private int dp(int i, int prevColor, int numNeighbourhoods) {
    if (numNeighbourhoods > target) {
      return INF;
    }
    if (i == m) {
      return numNeighbourhoods == target ? 0 : INF;
    }
    if (memo[i][prevColor][numNeighbourhoods] != -1) {
      return memo[i][prevColor][numNeighbourhoods];
    }
    int best = INF;
    // If currHouse is already painted
    if (houses[i] != 0) {
      int existingColor = houses[i];
      int newNeighborhoods = numNeighbourhoods + (existingColor == prevColor ? 0 : 1);
      if (newNeighborhoods <= target) {
        best = dp(i + 1, existingColor, newNeighborhoods);
      }
    } else { // currHouse is NOT currently painted
      // Try every possible color
      for (int color = 1; color <= n; color++) {
        int newNeighborhoods = numNeighbourhoods + (color == prevColor ? 0 : 1);
        if (newNeighborhoods <= target) {
          int next = dp(i + 1, color, newNeighborhoods);
          if (next < INF) {
            best = Math.min(best, cost[i][color - 1] + next);
          }
        }
      }
    }
    return memo[i][prevColor][numNeighbourhoods] = best;
  }
}
```

**CPP**

- Pass `nums` as a function parameter by reference: `std::vector<std::vector<int>> &nums`
- Make a local reference to `nums` with `std::vector<int> const *nums` and `this->nums = &nums;`

```cpp
class Solution {
private:
  int const INF = INT_MAX / 2;
  int m, n, target;

  // Using pointers to avoid copying the large input vectors
  std::vector<int> const *houses;
  std::vector<std::vector<int>> const *cost;
  // memo[i][prevColor][numNeighbourhoods]
  std::vector<std::vector<std::vector<int>>> memo;

  int dp(int i, int prevColor, int numNeighbourhoods) {
    if (numNeighbourhoods > target) {
      return INF;
    }
    if (i == m) {
      return numNeighbourhoods == target ? 0 : INF;
    }
    if (memo[i][prevColor][numNeighbourhoods] != -1) {
      return memo[i][prevColor][numNeighbourhoods];
    }
    int best = INF;
    // If currHouse is already painted
    if ((*houses)[i] != 0) {
      int existingColor = (*houses)[i];
      int newNeighborhoods = numNeighbourhoods + (existingColor == prevColor ? 0 : 1);
      if (newNeighborhoods <= target) {
        best = dp(i + 1, existingColor, newNeighborhoods);
      }
    } else {
      // currHouse is NOT currently painted, try every possible color
      for (int color = 1; color <= n; color++) {
        int newNeighborhoods = numNeighbourhoods + (color == prevColor ? 0 : 1);
        if (newNeighborhoods <= target) {
          int next = dp(i + 1, color, newNeighborhoods);
          if (next < INF) {
            best = std::min(best, (*cost)[i][color - 1] + next);
          }
        }
      }
    }
    return memo[i][prevColor][numNeighbourhoods] = best;
  }

public:
  int minCost(std::vector<int> &houses, std::vector<std::vector<int>> &cost, int m, int n, int target) {
    this->houses = &houses;
    this->cost = &cost;
    this->m = m;
    this->n = n;
    this->target = target;
    // Initialize 3D std::vector with -1
    this->memo.assign(m, std::vector<std::vector<int>>(n + 1, std::vector<int>(target + 1, -1)));
    int result = dp(0, 0, 0);
    return result >= INF ? -1 : result;
  }
};
```

## Array Index Methods

**FORWARDS**

- Start at index `1`
- End at either index `n` inclusive or exclusive

```java
// Forwards
int[] dp = new int[n + 1];
// Normally set dp[0] = 0 (or whatever base case)
for (int i = 1; i <= n; i++) {
  if (nums[i - 1] >= target) {
    dp[i] = dp[i - 1] + 1;
  } else {
    dp[i] = dp[i - 1];
  }
}
```

**BACKWARDS**

- Start at index `n - 2`
- End at index `0`

```java
// Backwards
int[] dp = new int[n + 1];
// Normally set dp[n - 1] = 0 (or whatever base case)
for (int i = n - 2; i >= 0; i--) {
  if (nums[i + 1] >= target) {
    dp[i] = dp[i + 1] + 1;
  } else {
    dp[i] = dp[i + 1];
  }
}
```

### Both Ends of Array using on `i`

Start `i = 0` and use `n - 1 - i` or `n - i - 1` to start from both ends

End/terminal condition: `if (i >= n / 2) { return 0; }`

See 3429.paint-house-iv

## 1-Indexed Array

1-Indexed Array means that `index 0 == 1st element == (i is 1)` in terms of counting

Will need to use `i+1` when checking for boundaries instead of `i` because everything is shifted forward by 1

See: 2969.minimum-number-of-coins-for-fruits-ii

## Boolean to Integer Hack

If we want to store a `boolean` value in `Integer[][][] dp` we can use `0` and `1` to represent `true` and `false`

Toggle value of `0` and `1` with:

```java
dp(x, y, (canReduce + 1) % 2);

dp(x, y, canReduce ^ 1); // 0 ^ 1 == 1 && 1 ^ 1 == 0
```

## Digit DP

Convert number to string using `std::to_string` or `String.valueOf()`

Reconstruct number STARTING from index 0 which corresponds to LEFT-MOST digit of num

Note: We start off by setting `isCurrDigitBound` to `True/1` because we do NOT want to exceed the given digit of num, we want to build UP TO the given digit

```
Digit: 2048
Index: 0123
```

```java
int num = 123;
String s = String.valueOf(num);
// s = "123"
dp(0, 1);
int dp(int i, int isCurrDigitBound) {
  //...
}
```

Also see `for (char c : Integer.toString(charCount).toCharArray()) {` in 443.string-compression

## Handling Edge Cases for Memoisation

### Comparing with Initial Value to Skip

Sometimes the initial value (e.g. `-1` CANNOT be used since when we want to store it in dp/memo, it gives an invalid array index)

- See: 3176.find-the-maximum-length-of-a-good-subsequence-i where we use `[prev+1]`

The fix is to add a check to the `if()` condition to SKIP the first/initial value given

```java
int dp(int currCol, int prevVal) {
  if (currCol == n) {
    return 0;
  }
  // Use the req-calculated value [negative indexes not allowed in arrays, so skip them]
  if (memo[currCol][prevVal] != -1) {
    return memo[currCol][prevVal];
  }
  int result = Integer.MAX_VALUE;
  for (int currVal = 0; currVal <= 9; currVal++) {
    if (currCol == 0 || currVal != prevVal) { // <- HERE
      // m - cnt[currCol][currVal] == cost to change all values in currCol to currVal, then currVal becomes prevVal for NEXT column
      result = Math.min(result, m - cnt[currCol][currVal] + dp(currCol + 1, currVal));
    }
  }
  return memo[currCol][prevVal] = result;
}
```

Example

- 3122.minimum-number-of-operations-to-satisfy-conditions

### Using a GLOBAL `static final` Sentinel Value for Base Case

```java
class Solution {
  int n, k;
  int[] nums;
  int[] digitCounts;
  List<Integer>[][] memo;
  private static final List<Integer> NOT_FOUND = new ArrayList<>(); // <-- HERE

  public int[] concatenatedDivisibility(int[] nums, int k) {
    this.k = k;
    this.n = nums.length;
    this.nums = nums;
    // Sort to get the lexicographically smallest and to BREAK later on
    Arrays.sort(nums);
    digitCounts = new int[n];
    for (int i = 0; i < nums.length; i++) {
      int num = nums[i];
      int digitCount = 0;
      while (num > 0) {
        digitCount++;
        num /= 10;
      }
      digitCounts[i] = digitCount;
      // digitCounts[i] = (nums[i] == 0 ? 1 : (int) Math.log10(nums[i]) + 1);
    }
    this.memo = new List[k][1 << n];
    List<Integer> result = dp(0, 0);
    int[] lexicoSmallest = new int[result.size()];
    for (int i = 0; i < result.size(); i++) {
      lexicoSmallest[i] = result.get(i);
    }
    return lexicoSmallest;
  }

  List<Integer> dp(int currMask, int currRem) {
    if (currMask == (1 << n) - 1) {
      return currRem == 0 ? new ArrayList<>() : NOT_FOUND; // <-- HERE
    }
    if (memo[currRem][currMask] != null) {
      return memo[currRem][currMask];
    }
    List<Integer> lexicoSmallest = NOT_FOUND; // <-- HERE
    for (int i = 0; i < n; i++) {
      if ((currMask & (1 << i)) != 0) {
        continue;
      }
      int newRem = ((int) (currRem * Math.pow(10, digitCounts[i])) + nums[i]) % k;
      if (newRem < 0) {
        newRem += k;
      }
      List<Integer> tail = dp(currMask | (1 << i), newRem);
      if (tail != NOT_FOUND) { // <-- HERE
        List<Integer> cand = new ArrayList<>();
        cand.add(nums[i]);
        cand.addAll(tail);
        lexicoSmallest = cand;
        break; // BREAK here to get the lexicographically smallest
      }
    }
    return memo[currRem][currMask] = lexicoSmallest;
  }
}
```

## Preventing Integer Overflow/Underflow

Top Down DP Recursion Base Case: `if (i == nums1.length || j == nums2.length) { return Integer.MIN_VALUE; }`

### Example 1

Problem: Integer overflow/underflow with `Integer.MIN_VALUE` we want use the returned value for addition/subtraction

Solution: Use `Math.max(dp(nextState), 0)`

See: 1458.max-dot-product-of-two-subsequences

```java
class Solution {
  int[][] memo;
  int[] nums1;
  int[] nums2;

  public int dp(int i, int j) {
    if (i == nums1.length || j == nums2.length) {
      return Integer.MIN_VALUE;
    }
    if (memo[i][j] != -1) {
      return memo[i][j];
    }
    int use = nums1[i] * nums2[j] + Math.max(dp(i + 1, j + 1), 0); // <-- HERE
    // return memo[i][j] = Math.max(use, Math.max(skipI, skipJ));
    return memo[i][j] = Math.max(use, Math.max(dp(i + 1, j), dp(i, j + 1)));
  }

  public int maxDotProduct(int[] nums1, int[] nums2) {
    this.memo = new int[nums1.length][nums2.length];
    for (int[] row : memo) {
      Arrays.fill(row, -1);
    }
    this.nums1 = nums1;
    this.nums2 = nums2;
    return dp(0, 0);
  }
}
```

### Example 2

Problem: Integer overflow/underflow with `Integer.MIN_VALUE` and `Integer.MAX_VALUE`

Solution: Return sentinel value of `Integer.MIN_VALUE / 2` and `Integer.MAX_VALUE / 2`

See

- 3473.sum-of-k-subarrays-with-length-at-least-m
- 3573.best-time-to-buy-and-sell-stock-v

```java
// Custom Sentinel Negative Value
private static final int NEG_INF = Integer.MIN_VALUE / 2;
private static final int NEG_INF = Integer.MIN_VALUE / 4;

private static final long NEG_INF = Long.MIN_VALUE / 2;
private static final long NEG_INF = Long.MIN_VALUE / 4;

private static final int NEG_INF = (int) -1e9;  // -1_000_000_000
private static final long NEG_INF = (long) -1e14;
```

## Common Causes of Errors

**No Base Case for Recursion**

- Either return 0 or 1 once you reach the end of input array

**Forgot to initialise `memo[][]` values to `-1` or `0`**

- In Java, you NEED to use `for (int[] row : memo) { Arrays.fill(row, -1); }` or `Arrays.stream(dp).forEach(row -> Arrays.fill(row, -1));`
- In C++, you are able to initialise in the declaration `std::vector<std::vector<int>> memo(m, std::vector<int>(n, -1))` or `this->memo.assign(m, std::vector<int>(n, -1))` or `this->memo.resize(m, std::vector<int>(n, -1))`

**Memoisation parameters are NOT sufficient/does NOT cover all possible cases (`memo[i][j]` TOO SIMPLISTIC )**

- E.g. For 1751.maximum-number-of-events-that-can-be-attended-ii we CANNOT use `memo[i][numEventsAttended]` and need to use the parameter `prevEventEnd` since we can reach the SAME index `i` with SAME `numEventsAttended` but with DIFFERENT `prevEventEnd`
- However we also cannot use `prevEventEnd` since its limit is `10^9` which would lead to MLE
- Solution: Either use `String` or use **binary search** to find optimal next index (instead of just incrementing index `i` blindly by one each time)

# DFS

Use `recursion`

- Make sure base case/ending case is clearly defined

## DFS Cycle Find

Use WHITE (0), GREY (1), BLACK (2) coloring

## DFS Cycle Removal

- 1192.critical-connections-in-a-network dfs() removes ALL edges that are in cycle
- 1579 dfs() removes SINGLE edge that causes cycle

# Exponential

## 2^x that does NOT Overflow

```cpp
// 2^x that does NOT overflow
int myExp2(int x) {
  int result = 1;
  while (x--) {
    result = (result * 2) % mod;
  }
  return result;
}
```

# Formulas

## Convert 2D Matrix Cell Coordinate (i, j) to Index Number (Flatten 2D Matrix)

- This function converts a cell of a matrix/grid (of size `m * n`) to an index/number
- Note the indices start from `0` and go to `(m * n) - 1` (left to right, top to bottom)
- Note
  - `m = grid.length`
  - `n = grid[0].length`
  - We need to use **`n`** (i.e. number of columns) to ensure formula works with non-square matrix/grids (where `grid.length != grid[0].length`)
- Examples
  - See: 3605.shift-2d-grid

```java
int cellToIndex(int i, int j) {
  return i * n + j;
}

int cellToIndex(int x, int y) {
  return x * n + y;
}

int encodeCell(int row, int col) {
  return row * numCols + col;
}
```

```
# Example of a 3x3 matrix
encoded:  0   1   2
          3   4   5
          6   7   8
```

### Decoding Index Number Back to 2D Matrix Cell

To recover (row, col) from an encoded cell, you invert the formula:

```java
int decodedRow = encodedCell / cols;   // integer division → row
int decodedCol = encodedCell % cols;   // remainder        → col
```

## Binary Search on 2D Matrix Using Single Index 'mid'

- See: 74.search-a-2d-matrix
  - `m = matrix.length`
  - `n = matrix[0].length`
  - `mid = (left + right) / 2`
  - **`row = mid / n`** (floor division, Math.floor)
  - **`col = mid % n`**
- Flatten 2D matrix into 1D matrix through use of a single index, that can be used for binary search

```java
public class Solution {
  public boolean searchMatrix(int[][] matrix, int target) {
    int m = matrix.length;
    int n = matrix[0].length;
    int left = 0;
    int right = m * n - 1;
    while (left <= right) {
      // int mid = (left + right) / 2;
      int mid = left + (right - left) / 2;
      if (matrix[mid / n][mid % n] == target) {
        return true;
      }
      if (matrix[mid / n][mid % n] < target) {
        left = mid + 1;
      } else {
        right = mid - 1;
      }
    }
    return false;
  }
}
```

## Filter out numbers that end with digit `k`

```java
public class Solution {
  public boolean getNumbersThatEndWithK(int upperBound, int k) {
    List<Integer> list = new ArrayList<>();
    for (int i = 0; i <= upperBound; i++) {
      // Filter out numbers that end with digit 'k'
      if (i % 10 == k) {
        list.add(i);
      }
    }
    int[] nums = list.stream().mapToInt(i -> i).toArray();
    // int[] nums = new int[list.size()];
    // for (int i = 0; i < list.size(); i++) {
    //   nums[i] = list.get(i);
    // }
    return nums;
  }
}
```

## Flatten 2D Grid to Single Array + Shifting

The element at `grid[i][j]` is moved to `grid[i][j + 1]`

The element at `grid[i][n - 1]` moves to `grid[i + 1][0]`

The element at `grid[m - 1][n - 1]` is moved to `grid[0][0]`

```java
class Solution {
  // @param k: Number of shifts
  public int[][] shiftGrid(int[][] grid, int k) {
    int m = grid.length;
    int n = grid[0].length;
    int[] flattenedGrid = new int[m * n];
    for (int i = 0; i < m; i++) {
      for (int j = 0; j < n; j++) {
        flattenedGrid[(i * n) + j] = grid[i][j];
      }
    }
    k %= flattenedGrid.length;
    int[] shiftedGrid = new int[flattenedGrid.length];
    for (int i = 0; i < flattenedGrid.length; i++) {
      int newIndex = (i + k) % flattenedGrid.length;
      shiftedGrid[newIndex] = flattenedGrid[i];
    }
    int[][] resultGrid = new int[m][n];
    for (int i = 0; i < m; i++) {
      for (int j = 0; j < n; j++) {
        resultGrid[i][j] = shiftedGrid[(i * n) + j];
      }
    }
    return resultGrid;
  }
}

class Solution2 {
  // @param k: Number of shifts
  public int[][] shiftGrid(int[][] grid, int k) {
    int m = grid.length;
    int n = grid[0].length;
    k = k % (m * n);
    int[][] result = new int[m][n];
    for (int i = 0; i < m; i++) {
      for (int j = 0; j < n; j++) {
        // pos == index in flattened then shifted grid
        int pos = (i * n + j + k) % (m * n);
        int x = pos / n;
        int y = pos % n;
        result[x][y] = grid[i][j];
      }
    }
    return result;
  }
}
```

## Middle Element to Avoid Integer Overflow

```java
int mid = left + (right - left) / 2;
```

# Graph

See 743.network-delay-time/743.network-delay-time

## Data Structure

> `List<Integer>[]` is preferred over `Map<Integer, List<Integer>>`

Possible data structures:

- `List<Integer>[]`
- `List<int[]>[]`
- `Map<Integer, List<Integer>>` or `Map<Integer, List<int[]>>`
- `List<List<Integer>>` or `List<List<int[]>>`

```java
// List<Integer>[] graph = new ArrayList[n];
List<Integer>[] graph = new List[n];
for (int i = 0; i < n; i++) {
  graph[i] = new ArrayList<>();
}
for (int[] e : edges) {
  graph[e[0]].add(e[1]);
  graph[e[1]].add(e[0]);
}
```

```java
class Solution {
  List<int[]>[] adjList;

  public int networkDelayTime(int[][] times, int n, int k) {
    // Build the adjacency list
    this.adjList = new List[n + 1];
    for (int i = 1; i <= n; i++) {
      adjList[i] = new ArrayList<>();
    }
    for (int[] time : times) {
      int source = time[0];
      int dest = time[1];
      int travelTime = time[2];
      adjList[source].add(new int[] { dest, travelTime });
    }
    // Sort edges in ascending order of travel time
    for (int node = 1; node <= n; node++) {
      Collections.sort(adjList[node], (a, b) -> Integer.compare(a[1], b[1]));
    }
  }
}
```

```java
List<List<Integer>> graph = new ArrayList<>();
int n = edges.length;
for (int i = 0; i < n; i++) {
  graph.add(new ArrayList<>());
}
for (int[] e : edges) {
  graph.get(e[0]).add(e[1]);
  graph.get(e[1]).add(e[0]);
}

// Iterating through graph
for (int neiNode : graph.get(currNode)) {
  //...
}
```

```java
Map<Integer, List<Integer>> graph = new HashMap<>();
for (int[] e : edges) {
  graph.computeIfAbsent(e[0], f -> new ArrayList<>()).add(e[1]);
  graph.computeIfAbsent(e[1], f -> new ArrayList<>()).add(e[0]);
}

// Iterating through graph
for (int neiNode : graph.getOrDefault(currNode, new ArrayList<>())) {
  //...
}
```

## Complete Graph

Complete graphs are graphs that have an edge between every single vertex in the graph

## Connected Graph

A connected graph is a graph in which it's possible to get from every vertex in the graph to every other vertex through a series of edges, called a path

The minimum number of edges for undirected connected graph is `(n-1)` edges where `n` is the number of vertices

```java
// Assuming graph is a tree (i.e. has NO cycles)
int numNodesInConnectedGraph = edges.size() + 1; // List<List<Integer>> edges
int numNodesInConnectedGraph = edges.length + 1; // int[][] edges
```

## Eulerian Path / Eulerian Circuit

An Eulerian Path is a path in a graph that **visits every EDGE exactly once** (allowing for revisiting vertices)

An Eulerian Circuit/Eulerian Cycle is an Eulerian path that **starts and ends at the same VERTEX** (cycle)

For the existence of Eulerian paths it is necessary that `0` or `2` vertices have an ODD degree

- If there are **no vertices of odd degree**, all Eulerian paths are cycles
- If there are **exactly two vertices of odd degree**, all Eulerian paths start at one of them and end at the other

A graph has an Eulerian Path if and only if:

- We have `outDegree[i] == inDegree[i]` for each node `i` i.e. Cycle
- We have `outDegree[i] == inDegree[i]` for all nodes `i` except exactly two nodes `x` and `y` that satisfy:
  - `outDegree[x] = inDegree[x] + 1` (x = start node)
  - `outDegree[y] = inDegree[y] - 1` (y = end node)

Resources

- [Resource - cp-algorithms](https://cp-algorithms.com/graph/euler_path.html)

Questions

- 332.reconstruct-itinerary
- 2097.valid-arrangement-of-pairs

## Hamiltonian Path

A Hamiltonian Path is a path in an undirected or directed graph that **visits each VERTEX exactly once**

A Hamiltonian Cycle is a Hamiltonian path **starts and ends at the same VERTEX** (cycle)

## Minimum Spanning Tree

A minimum spanning tree (MST) or minimum weight spanning tree is a subset of the edges of a connected, edge-weighted undirected graph that connects all the vertices together, without any cycles and with the minimum possible total edge weight

MST = A Spanning Tree whose sum of edge weights is as small as possible

- A Spanning Tree ST of an undirected graph G is a subgraph that is a tree which includes all of the vertices of G
- Note: A graph that is NOT connected will NOT contain a spanning tree
  Both **Kruskal's Algorithm** and **Prim's Algorithm** are used to construct a "minimum spanning tree (MST)" of a "weighted undirected graph"

Note: A MST becomes complete as soon as it contains `(n-1)` edges because a tree with `n` nodes will always have `(n-1)` edges

- Or alternatively a MST becomes complete as soon as it contains `n` nodes

`while(!pq.isEmpty && edgesUsed < n - 1)`
`while(!pq.isEmpty && visitedNodes.size() < n)`

### Kruskal's Algorithm

Kruskal's Algorithm starts from the LOWEST WEIGHTED EDGE and traverses edges based on lowest weight to create MST

Kruskal's Algorithm performs better in sparse graphs (graphs with lower number of edges)

Use **Heap Priority Queue** or **List** data structure to sort edges in ascending order of weights initially

Use **Union Find** or **Disjoint Set Union (DSU)** data structure to determine if vertices/nodes are connected already

`while(!pq.isEmpty && edgesUsed < n - 1)`

In Kruskal's Algorithm, you do not keep one connected component but a forest

- At each stage, you look at the globally smallest edge that does not create a cycle in the current forest
- Such an edge has to necessarily merge two trees in the current forest into one
- Since you start with N single-vertex trees, in N-1 steps, they would all have merged into one if the graph was connected

Complexity

- Time Complexity: `O(E * log(E))`
  - Creating graph costs `O(E)`
  - Costs `O(E * log(E))` to push all edges onto pq initially (or to sorting all edges)
  - Iterate through all edges and perform union find
    - If using BOTH path compression AND union by rank then each find() and union() operation costs `O(alpha(V))` which is amortised constant time `O(1)`
    - If using only path compression OR union by rank then each find() and union() operation costs `O(log(V))` hence `O(E * log(V))`
- Space Complexity: `O(V + E)`
  - Storing graph costs `O(V + E)`
  - PQ costs `O(E)`

### Prim's Algorithm

Prim's Algorithm starts from the ROOT NODE/VERTEX and traverses from vertex to vertex adjacently to create MST

Prim's Algorithm is significantly faster in dense graphs (graphs with many more edges than vertices)

Use **Heap Priority Queue** data structure and push root node with weight of 0 onto pq initially

- Then visit adjacent nodes and for each adjacent node push (neiNode, neiWeight) onto pq

Use visited set and break when visited.size() == number of vertices/nodes

- Can also use `visited` array and `numNodesVisited` variable counter

`while(!pq.isEmpty && visitedNodes.size() < n)`

In Prim's Algorithm, you always keep a connected component, starting with a single vertex

- You look at all edges from the current component to other vertices and find the smallest among them
- You then add the neighbouring vertex to the component, increasing its size by 1
- In N-1 steps, every vertex would be merged to the current one if we have a connected graph

Complexity

- Time Complexity: `O(E * log(V))`
  - Creating graph costs `O(E)`
  - We visit all nodes in graph and push each node onto pq costing `O(log(V))`
    - For each node visited, we examine all its edges to find adjacent nodes hence `O(E * log(V))`
- Space Complexity: `O(V + E)`
  - Storing graph costs `O(V + E)`
  - PQ costs `O(V)`

## Single-Source Shortest Path

### Dijkstra's Algorithm

> Dijkstra's Algorithm solves the "single-source shortest path" problem in a weighted directed graph with **non-negative** weight edges

Use **Heap Priority Queue** and push starting node onto `pq` initially

- Pop currNode from `pq`
- Visited adjacent neighbours and push `(neiNode, neiWeight)` onto `pq`
- Break if you pop `endNode` from `pq`

Complexity Analysis:

Time Complexity: `O(E + (V * log(V))`

- Creating graph costs `O(E)`
- We visit all nodes in graph and push each node onto pq costing `O(log(V))`, hence `O(V * log(V))`

Space Complexity: `O(V + E)`

- Storing graph costs `O(V + E)`
- PQ costs `O(V)`

#### Overview

Dijkstra's Algorithm is a greedy graph algorithm that finds the shortest path from a single source vertex to all other vertices in a weighted graph with non-negative edge weights. Developed by Edsger W. Dijkstra in 1956 and published in 1959, it is one of the most important and widely used algorithms in computer science. The algorithm works by iteratively selecting the unvisited vertex with the smallest known distance, updating the distances of its neighbors, and marking it as visited.

When implemented with a priority queue (min-heap), Dijkstra's Algorithm achieves O((V+E) log V) time complexity, making it efficient for sparse graphs. It is the foundation for many real-world routing and navigation systems.

#### How It Works

Dijkstra's Algorithm initializes the distance to the source as 0 and all other distances as infinity. It uses a priority queue to always process the vertex with the smallest tentative distance next. For each processed vertex, it examines all outgoing edges and relaxes them -- if a shorter path to a neighbor is found through the current vertex, the neighbor's distance is updated. Once a vertex is dequeued and processed, its shortest distance is finalized.

```java
class Solution {
  public int minCost(int source, int target, int[][] edges) {
    Map<Integer, List<int[]>> graph = new HashMap<>();
    for (int[] e : edges) {
      int u = e[0];
      int v = e[1];
      int dist = e[2];
      graph.computeIfAbsent(u, f -> new ArrayList<>()).add(new int[] { v, dist });
      graph.computeIfAbsent(v, f -> new ArrayList<>()).add(new int[] { u, dist });
    }
    // pq = { node, dist }
    PriorityQueue<int[]> pq = new PriorityQueue<int[]>((a, b) -> Integer.compare(a[1], b[1]));
    // currNode, numSteps
    pq.offer(new int[] { source, 0 });
    int[] dist = new int[edges.length];
    Arrays.fill(dist, Integer.MAX_VALUE);
    dist[source] = 0;
    // Dijkstra's Algorithm
    while (!pq.isEmpty()) {
      int[] curr = pq.poll();
      int currNode = curr[0];
      int numSteps = curr[1];
      // Reach last node (note cannot return dist[n - 1] because min dist does not always equal min dist to reach last node, see example2)
      if (currNode == target) {
        return numSteps;
      }
      for (int[] nei : graph.getOrDefault(currNode, new ArrayList<>())) {
        int neiNode = nei[0];
        int edgeWeight = nei[1];
        // If we can reach neiNode with lower distance
        if (numSteps + edgeWeight < dist[neiNode]) {
          dist[neiNode] = numSteps + edgeWeight;
          pq.offer(new int[] { neiNode, numSteps + edgeWeight });
        }
      }
    }
    return -1;
  }
}
```

```java
class Solution {
  public int minCost(int source, int target, int[][] edges) {
    int n = 0;
    for (int[] e : edges) {
      n = Math.max(n, Math.max(e[0], e[1]));
    }
    n++;
    List<int[]>[] graph = new ArrayList[n];
    for (int i = 0; i < n; i++) {
      graph[i] = new ArrayList<>();
    }
    for (int[] e : edges) {
      int u = e[0];
      int v = e[1];
      int w = e[2];
      graph[u].add(new int[] { v, w });
      graph[v].add(new int[] { u, w });
    }
    PriorityQueue<int[]> pq = new PriorityQueue<>((a, b) -> Integer.compare(a[1], b[1]));
    int[] dist = new int[n];
    Arrays.fill(dist, Integer.MAX_VALUE);
    dist[source] = 0;
    pq.offer(new int[] { source, 0 });
    while (!pq.isEmpty()) {
      int[] curr = pq.poll();
      int currNode = curr[0];
      int numSteps = curr[1];
      if (currNode == target) {
        return numSteps;
      }
      if (numSteps > dist[currNode]) {
        continue;
      }
      for (int[] nei : graph[currNode]) {
        int neiNode = nei[0];
        int edgeWeight = nei[1];
        if (numSteps + edgeWeight < dist[neiNode]) {
          dist[neiNode] = numSteps + edgeWeight;
          pq.offer(new int[] { neiNode, dist[neiNode] });
        }
      }
    }
    return -1;
  }
}
```

### Bellman-Ford's Algorithm

> Bellman-Ford's Algorithm solves the "single-source shortest path" problem in a weighted directed graph with **negative** weight edges

[Resource - cp-algorithms](https://cp-algorithms.com/graph/bellman_ford.html)

Bellman–Ford works by:

- Relaxing (updating) all edges repeatedly.
- Each relaxation tries to improve the shortest distance to a node using one more edge.
- After `n - 1` rounds, all shortest paths are guaranteed to be found (because the longest simple path has at most `n - 1` edges).

Once distances are finalized:

- The maximum distance tells us when the last node receives the signal.
- If any node is still unreachable (`INF`), return `-1`

Complexity Analysis:

- Time Complexity: O(VE)
- Space Complexity: O(V)

#### Overview

The Bellman-Ford Algorithm computes the shortest paths from a single source vertex to all other vertices in a weighted directed graph. Unlike Dijkstra's Algorithm, Bellman-Ford can handle graphs with negative edge weights and is capable of detecting negative-weight cycles -- cycles whose total weight is negative, which would make shortest paths undefined. The algorithm works by repeatedly relaxing all edges, guaranteeing that after V-1 iterations (where V is the number of vertices), all shortest path distances have been correctly computed.

Named after Richard Bellman and Lester Ford Jr., this algorithm is fundamental in network routing (used in the distance-vector routing protocol RIP) and serves as a subroutine in Johnson's Algorithm for all-pairs shortest paths.

#### How It Works

Bellman-Ford initializes all distances to infinity except the source (distance 0). It then performs `V-1` iterations, where each iteration relaxes every edge in the graph. Relaxing an edge `(u, v)` with weight `w` means checking if `dist[u] + w < dist[v]`, and if so, updating `dist[v]`. After `V-1` iterations, if any edge can still be relaxed, the graph contains a negative-weight cycle.

#### Example

Consider the following weighted directed graph:

```
        6        -1
    A -----> B ------> C
    |        ^         |
    |  7     | -2      | 5
    v        |         v
    D -----> E <------ C
        8        5

    A --7--> D --8--> E ---(-2)--> B
```

Edge list (with weights):

```
(A, B, 6), (A, D, 7), (B, C, -1), (C, E, 5), (D, E, 8), (E, B, -2)
```

**Bellman-Ford from source `A`:**

Initial distances: `A=0, B=inf, C=inf, D=inf, E=inf`

**Iteration 1:** (Relax all edges)

| Edge     | Check          | Update?   | Distances                       |
| -------- | -------------- | --------- | ------------------------------- |
| (A,B,6)  | 0+6=6 < inf    | Yes, B=6  | `A=0, B=6, C=inf, D=inf, E=inf` |
| (A,D,7)  | 0+7=7 < inf    | Yes, D=7  | `A=0, B=6, C=inf, D=7, E=inf`   |
| (B,C,-1) | 6+(-1)=5 < inf | Yes, C=5  | `A=0, B=6, C=5, D=7, E=inf`     |
| (C,E,5)  | 5+5=10 < inf   | Yes, E=10 | `A=0, B=6, C=5, D=7, E=10`      |
| (D,E,8)  | 7+8=15 > 10    | No        | `A=0, B=6, C=5, D=7, E=10`      |
| (E,B,-2) | 10+(-2)=8 > 6  | No        | `A=0, B=6, C=5, D=7, E=10`      |

**Iteration 2:** (Relax all edges again)

| Edge      | Check                   | Update? | Distances                  |
| --------- | ----------------------- | ------- | -------------------------- |
| All edges | No further improvements | No      | `A=0, B=6, C=5, D=7, E=10` |

**Negative cycle check (Iteration V):** No edge can be relaxed further, so no negative cycle exists.

Result: Shortest distances from A: `A=0, B=6, C=5, D=7, E=10`

#### Implementation

```java
int[] BellmanFord(int[][] graph, int src) {
  int V = this.V; // number of vertices in graph
  int E = graph.length; // number of edges in graph
  int[] dist = new int[V];
  // Step 1: Initialize distances from src to all other vertices as INF
  Arrays.fill(dist, Integer.MAX_VALUE);
  dist[src] = 0;
  // Step 2: Relax all edges |V| - 1 times
  // A simple shortest path from src to any other vertex can have at-most |V| - 1 edges
  for (int i = 1; i < V; i++) {
    for (int j = 0; j < E; j++) {
      int u = graph[j][0];
      int v = graph[j][1];
      int weight = graph[j][2];
      if (dist[u] != Integer.MAX_VALUE && dist[u] + weight < dist[v]) {
        dist[v] = dist[u] + weight;
      }
    }
  }
  // Step 3: Check for negative-weight cycles
  // The above step guarantees shortest distances if graph does NOT contain negative weight cycle. If we get a shorter path, then there is a cycle.
  for (int j = 0; j < E; ++j) {
    int u = graph[j][0];
    int v = graph[j][1];
    int weight = graph[j][2];
    if (dist[u] != Integer.MAX_VALUE && dist[u] + weight < dist[v]) {
      System.out.println("Graph contains negative weight cycle");
      return new int[] { -1 }; // Indicate negative cycle
    }
  }
  printArr(src, dist);
  return dist;
}

void printArr(int src, int[] dist) {
  System.out.println("Vertex Distance from Source: " + src);
  for (int i = 0; i < dist.length; ++i) {
    System.out.println(i + " -> " + dist[i]);
  }
}
```

### Shortest Path Faster Algorithm (SPFA)

SPFA (Shortest Path Faster Algorithm) is an optimized version of Bellman–Ford.

Instead of relaxing all edges every time, we:

- Only re-process nodes whose distance was actually improved
- Use a queue to propagate distance updates efficiently

Whenever a node’s shortest time decreases, its neighbors might also get a shorter path - so we push that node into the queue.

This avoids unnecessary work and is usually much faster in practice.

#### Overview

SPFA is an optimization of the Bellman-Ford algorithm for finding single-source shortest paths. It uses a queue to process only vertices whose distances have been updated, avoiding redundant relaxation of edges. On average, SPFA runs much faster than Bellman-Ford, though it has the same worst-case complexity of O(VE). SPFA can handle negative edge weights and is widely used in competitive programming, particularly in the Chinese competitive programming community where it originated.

#### How It Works

1. Initialize distances: source = 0, all others = infinity.
2. Push the source into a queue and mark it as in-queue.
3. While the queue is not empty, dequeue a vertex u and relax all its outgoing edges.
4. If a neighbor v's distance is improved `(dist[u] + w < dist[v])`, update it and add v to the queue if not already there.
5. The algorithm terminates when no more improvements can be made.

To detect negative cycles, count the number of times each vertex enters the queue. If any vertex enters more than V times, a negative cycle exists.

Input format: [n, m, src, u1, v1, w1, ...]. Output: distance from src to vertex n-1, or -1 if unreachable.

#### Worked Example

```
Graph with 5 vertices, source = 0:
    0 --(1)--> 1
    0 --(4)--> 2
    1 --(2)--> 2
    1 --(6)--> 3
    2 --(3)--> 3
    3 --(1)--> 4
```

**Initial:** dist = [0, INF, INF, INF, INF]. Queue = [0].

**Dequeue 0:** Relax edges.

- dist[1] = min(INF, 0+1) = 1. Enqueue 1.
- dist[2] = min(INF, 0+4) = 4. Enqueue 2.
  Queue = [1, 2].

**Dequeue 1:** Relax edges.

- dist[2] = min(4, 1+2) = 3. (2 already in queue, no re-enqueue needed.)
- dist[3] = min(INF, 1+6) = 7. Enqueue 3.
  Queue = [2, 3].

**Dequeue 2:** Relax edges.

- dist[3] = min(7, 3+3) = 6. (3 already in queue.)
  Queue = [3].

**Dequeue 3:** Relax edges.

- dist[4] = min(INF, 6+1) = 7. Enqueue 4.
  Queue = [4].

**Dequeue 4:** No outgoing edges. Queue empty.

**Final distances:** [0, 1, 3, 6, 7].

Shortest path to vertex 4: 0 -> 1 -> 2 -> 3 -> 4 with distance 7.

## All-Pairs Shortest Path

### Floyd-Warshall's Algorithm

`Floyd–Warshall` is an all-pairs shortest path algorithm:

- It repeatedly tries to improve the shortest path between every `(i, j)` by allowing an intermediate node `mid`
- After processing all intermediates, `dist[i][j]` stores the shortest time from `i` to `j`

Once all shortest paths are known:

- Look at the `row` corresponding to the starting node `k`.
- The maximum value in that row is the time when the last node receives the signal.
- If any node is unreachable (distance = `INF`), return `-1`

Complexity:

- Time complexity: `O(V^3)`
- Space complexity: `O(V^2)`

Where V is the number of vertices.

[Resource - cp-algorithms](https://cp-algorithms.com/graph/all-pair-shortest-path-floyd-warshall.html)

```cpp
class Solution {
public:
  void floydWarshall(int n, std::vector<std::vector<int>> &edges) {
    std::vector<std::vector<int>> dist(n, std::vector<int>(n, INT_MAX));
    for (auto &e : edges) {
      // dist[e[0]][e[0]] = 1;
      // dist[e[1]][e[1]] = 1;
      dist[e[0]][e[1]] = 1;
      dist[e[1]][e[0]] = 1;
    }
    // Floyd-Warshall Algorithm
    for (int k = 0; k < n; k++) {
      for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
          dist[i][j] = std::min(dist[i][j], dist[i][k] + dist[k][j]);
        }
      }
    }
  }
}
```

```java
class Solution {
  void floydWarshall(int n, int[][] edges) {
    int[][] dist = new int[n][n];
    for (int[] row : dist) {
      Arrays.fill(row, Integer.MAX_VALUE);
    }
    for (int[] e : edges) {
      // dist[e[0]][e[0]] = 1;
      // dist[e[1]][e[1]] = 1;
      dist[e[0]][e[1]] = 1;
      dist[e[1]][e[0]] = 1;
    }
    // Floyd-Warshall Algorithm
    for (int k = 0; k < n; k++) {
      for (int i = 0; i < n; i++) {
        if (dist[i][k] != Integer.MAX_VALUE) { // Prevent Integer Overflow [can also do `if (dist[i][k] < Integer.MAX_VALUE)`]
          for (int j = 0; j < n; j++) {
            if (dist[k][j] != Integer.MAX_VALUE) { // Prevent Integer Overflow [can also do `if (dist[i][k] < Integer.MAX_VALUE)`]
              dist[i][j] = std::min(dist[i][j], dist[i][k] + dist[k][j]);
            }
          }
        }
      }
    }
  }
}
```

## Topological Sort

Steps

- Create `graph` and record `indegrees`
- Push nodes with 0 indegree onto `queue`
- Trim leaf nodes one by one (by popping nodes off queue) and decreasing the indegree count of their neighbours by one

```java
class Solution {
  int topologicalSort(int[][] edges) {
    int n = edges.length;
    int[] inDegrees = new int[n];
    boolean[] visited = new boolean[n];
    Queue<Integer> q = new ArrayDeque<>();
    Map<Integer, List<Integer>> graph = new HashMap<>();
    // Topological sort to find cycles in directed graph
    for (int[] edge : edges) {
      graph.computeIfAbsent(edge[0], f -> new ArrayList<>()).add(edge[1]);
      inDegrees[edge[1]]++;
    }
    for (int i = 0; i < n; i++) {
      if (inDegrees[i] == 0) {
        q.offer(i);
      }
    }
    // Trim leaf nodes one by one
    while (!q.isEmpty()) {
      int currNode = q.poll();
      visited[currNode] = true;
      for (int nei : graph.getOrDefault(currNode, Collections.emptyList())) {
        if (--inDegrees[nei] == 0) {
          q.offer(nei);
        }
      }
    }
    // After above while loop finishes (i.e. when queue is EMPTY), the remaining nodes that have NOT been visited are part of a cycle
    for (int i = 0; i < n; i++) {
      if (!visited[i]) {
        //...
      }
    }
  }
}
```

```java
class Solution {
  int topologicalSort(int[][] edges, int n) {
    int[] inDegrees = new int[n];
    boolean[] visited = new boolean[n];
    Queue<Integer> q = new ArrayDeque<>();
    List<Integer>[] graph = new ArrayList[n];
    for (int i = 0; i < n; i++) {
      graph[i] = new ArrayList<>();
    }
    // Build graph
    for (int[] edge : edges) {
      graph[edge[0]].add(edge[1]);
      inDegrees[edge[1]]++;
    }
    // Add all sources
    for (int i = 0; i < n; i++) {
      if (inDegrees[i] == 0) {
        q.offer(i);
      }
    }
    // Topological sort
    while (!q.isEmpty()) {
      int curr = q.poll();
      visited[curr] = true;
      for (int nei : graph[curr]) {
        if (--inDegrees[nei] == 0) {
          q.offer(nei);
        }
      }
    }
    // Nodes not visited are part of a cycle
    for (int i = 0; i < n; i++) {
      if (!visited[i]) {
        // ...
      }
    }
    return 0;
  }
}
```

## Manhattan Distance

> Manhattan distance is the distance between two points in a grid when you can only move up, down, left, or right (no diagonal movement)
> For two points: `Point A = (x1, y1)`, `Point B = (x2, y2)`
> The Manhattan distance is: `|x1−x2|+|y1−y2|`

Trick to calculate Manhattan distance is to BFS from target cell to all other cells (since the eventual traversal/path to reach each cell will be the manhattan distance)

- See: 2812.find-the-safest-path-in-a-grid

```java
int manhattanDistance = Math.abs(x1 - x2) + Math.abs(y1 - y2)
```

# Hacks/Tricks

## Array Wrap Around

Utilise modulus `%`

```java
// 'i' == starting index
for (int i = 0; i < n; i++) {
  int prefixSum = 0;
  for (int j = 0; j < n; j++) {
    prefixSum += nums[(i + j + n) % n];
    //...
  }
}
```

See: 3542.non-negative-prefix-sum

## Array Indexing `0` or `1` using `sign`

The expression `arr[(sign + 1) / 2]` is used to convert the `sign` variable (which can be either `1` or `-1`) into a valid array index for the memoization table

Here's how it works:

When `sign = 1`: `(1 + 1) / 2 = 2 / 2 = 1`
When `sign = -1`: `(-1 + 1) / 2 = 0 / 2 = 0`

So this expression maps:

- `sign = -1` -> index `0`
- `sign = 1` -> index `1`

See: 3544.subtree-inversion-sum.java

## Bitwise OR `|` for True/False

See: 3098.find-the-sum-of-subsequence-powers

## `char`

Use `int[] count = new int[128]`

Can use `currChar - 'a'` to get index into array of size `int[] arr = new int[27]` where

- Start at character AFTER `'z'` which is `'{'` by using `int idx = 'a' + 26;` and afterwards using `currChar - 'a'`

| Dec | Char | Dec | Char    |
| --- | ---- | --- | ------- |
| 64  | `@`  | 96  | `` ` `` |
| 65  | `A`  | 97  | `a`     |
| 66  | `B`  | 98  | `b`     |
| 67  | `C`  | 99  | `c`     |
| 68  | `D`  | 100 | `d`     |
| 69  | `E`  | 101 | `e`     |
| 70  | `F`  | 102 | `f`     |
| 71  | `G`  | 103 | `g`     |
| 72  | `H`  | 104 | `h`     |
| 73  | `I`  | 105 | `i`     |
| 74  | `J`  | 106 | `j`     |
| 75  | `K`  | 107 | `k`     |
| 76  | `L`  | 108 | `l`     |
| 77  | `M`  | 109 | `m`     |
| 78  | `N`  | 110 | `n`     |
| 79  | `O`  | 111 | `o`     |
| 80  | `P`  | 112 | `p`     |
| 81  | `Q`  | 113 | `q`     |
| 82  | `R`  | 114 | `r`     |
| 83  | `S`  | 115 | `s`     |
| 84  | `T`  | 116 | `t`     |
| 85  | `U`  | 117 | `u`     |
| 86  | `V`  | 118 | `v`     |
| 87  | `W`  | 119 | `w`     |
| 88  | `X`  | 120 | `x`     |
| 89  | `Y`  | 121 | `y`     |
| 90  | `Z`  | 122 | `z`     |
| 91  | `[`  | 123 | `{ `    |
| 92  | `\`  | 124 | `\|`    |
| 93  | `]`  | 125 | `}`     |
| 94  | `^`  | 126 | `~`     |
| 95  | `_`  | 127 | `DEL`   |

## Constants

Random constants

```java
// double epsilon = 1e-5;
double epsilon = 1e-6
```

```java
this.memo = std::vector<std::vector<std::vector<long long>>>(nums.size(), std::vector<std::vector<long long>>(k + 1, std::vector<long long>(2, -1e16)));
// Initialise to large negative value
long long result = -1e15;
```

## Convert String to Int (for time purposes)

See 2933.high-access-employees/2933.high-access-employees

Use `Integer.valueOf()`

```java
int time = Integer.valueOf(timeStr.substring(0, 2)) * 60 + Integer.valueOf(timeStr.substring(2));
```

## Division

### Ceil Division

> Add `(divisor-1)` to `dividend`
> `(a + (b-1)) / b`
> a == Dividend
> b == Divisor

### Ceil Division for Median

See `MetroLandFestival.java`

Why (totalPeople + 1) / 2?

Because integer division truncates, this expression behaves differently for odd and even totals.

If `totalPeople` is **odd**

```
totalPeople = 5
target = (5 + 1) / 2 = 3
```

So we need cumulative population to reach at least 3.

That means we go past the exact half, 2.5, and land on the middle person.

```
coord:      1  2  3  4  5
population: 1  1  1  1  1
prefix:     1  2  3  4  5
```

We stop at coordinate 3, which is the true median.

If we had used `totalPeople / 2`, we would get 2, and stop at coordinate 2, which is NOT the best location.

If `totalPeople` is **even**

```
totalPeople = 4
target = (4 + 1) / 2 = 2 // because 5 / 2 = 2 in integer division
```

So we need cumulative population to reach at least 2.

```
coord:      1   2   3   4
population: 1   1   1   1
prefix:     1   2   3   4
```

We stop at coordinate 2.

For an even number of weighted points, any coordinate between the two middle values is optimal. Returning the lower middle one is perfectly fine.

## Flatten 2D Matrix into Stateful String and Check Neighbours of currCell

See: 1659.maximize-grid-happiness

`M = matrix.length`

`N = matrix[0].length`

TOP neighbour = `currIndex - N`

LEFT neighbour = `currIndex - 1`

```md
C = currCell
T = TOP neighbour
L = LEFT neighbour

|x|x|x|T|
|x|x|L|C|
```

## Index Matching for Modulo Pair Groups

See: 2911.minimum-changes-to-make-k-semi-palindromes

`if (s.charAt(l + (i * factor) + j) != s.charAt(l + ((subLength - i - 1) * factor) + j)) {}`

```java
public int numChangesForSemiPalindrome(int l, int r) {
  int n = r - l + 1;
  int minNumChanges = Integer.MAX_VALUE;
  for (int factor : factors.get(n)) {
    int subLength = n / factor;
    int numChanges = 0;
    // i brings us to start of each modulo pair group [(0, n-1), (1, n-2), (2, n-3))] of length subLength
    // Note: `i < len / 2` prevents checking the middle letter in odd length palindrome (since no pair will exist)
    for (int i = 0; i < subLength / 2; i++) {
      // j iterates through offsets/indices within each modulo group
      for (int j = 0; j < factor; j++) {
        if (s.charAt(l + (i * factor) + j) != s.charAt(l + ((subLength - i - 1) * factor) + j)) { // <-- HERE
          numChanges += 1;
        }
      }
    }
    minNumChanges = Math.min(minNumChanges, numChanges);
  }
  return minNumChanges;
}
```

## Index Shifting When Deleting an Element

Store all the evenPrefixSum and oddPrefixSum (up to and including index i) for every index i of the array

When you remove currIndex, even/odd index sum on its LEFT SIDE remain UNCHANGED

But the indexes on its RIGHT side will get interchanged/swapped

- Odd indices become even indices and even indices will become odd indices
- Therefore, on its RIGHT side, the oddIndexSum becomes evenIndexSum and evenIndexSum becomes oddIndexSum

Therefore `if (evenIndexSum == oddIndexSum)` becomes `if (evenSumBefore + oddSumAfter == oddSumBefore + evenSumAfter)`

See: 1664.ways-to-make-a-fair-array

## Index Ranges

> The range `[i, j]` contains/consists of `i - j + 1` elements (has a length of `i - j + 1`)
>
> The range `(i, j]` or `[i, j)` contains/consists of `i - j` elements (has a length of `i - j`)

## K'th Largest & K'th Smallest

`k'th` largest = `(n - k)'th` smallest

`k'th` smallest = `(n - k)'th` largest

## Use 0 instead of -1 if TLE

> Initialise `dp[][][]` as 0's and use `dp[i][j][k] = result + 1` and `return dp[i][j][k] - 1`
>
> Also use `int[][][]` instead of `vector<vector<vector<int>>>`

```cpp
class Solution {
public:
  int memo[1001][2001][4] = {};
  // vector<vector<vector<int>>> memo;
  int fire = 0;
  int earth = 1;
  int water = 2;
  int mod = 1e9 + 7;

  int dp(int i, int bal, int prevB, string const &aliceStr) {
    if (i == aliceStr.size()) {
      return bal > 1000;
    }
    if (memo[i][bal][prevB] != -1) {
      return memo[i][bal][prevB];
    }
    int a = aliceStr[i] == 'F' ? fire : aliceStr[i] == 'E' ? earth : water;
    int result = 0;
    for (int b = 0; b < 3; ++b) {
      if (b != prevB) {
        // F > E, E > W, W > F
        // int point = a == b ? 0 : a == water && b == fire ? -1 : b == water && a == fire ? 1 : a < b ? -1 : 1;
        int point = a == b                     ? 0
                    : a == fire && b == earth  ? -1
                    : a == earth && b == fire  ? 1
                    : a == water && b == fire  ? -1
                    : a == fire && b == water  ? 1
                    : a == earth && b == water ? -1
                    : a == water && b == earth ? 1
                                               : 0;
        result = (result + dp(i + 1, bal + point, b, aliceStr)) % mod;
      }
    }
    return memo[i][bal][prevB] = result;
    // memo[i][bal][prevB] = result + 1;
    // return memo[i][bal][prevB] - 1;
  }

  int countWinningSequences(string const &aliceStr) {
    memset(memo, -1, sizeof(memo)); // Can comment out if want to initialise to 0s
    return dp(0, 1000, 3, aliceStr);
  }
};
```

## Uses of 3D array `int[][][]`

If you want to have a `std::vector<std::vector<std::pair<int, int>>>` in Java, instead of using `List<List<Map.Entry<int, int>>>` you can instead of `int[][][]` with the size of the last array being `2`

- `int[][][] dp = new int[m][n][2];`
- `dp[i][j][0] = pair.first`
- `dp[i][j][1] = pair.second`
- `dp[i][j] = new int{ minNum, maxNum };`

# Heap Priority Queue

## Complexity Analysis

Time Complexity: `O(N * log(N))`

- Each operation offer()/poll() costs O(log(N)) where N is size of heap
- We offer/poll N elements to heap

Space Complexity: `O(N)`

`k'th` largest = `(n - k)'th` smallest

`k'th` smallest = `(n - k)'th` largest

See interview-questions/2023/atlassian/q4.java

## K'th Largest

Use **MIN** heap of size `k` so that K'th LARGEST element will be at the TOP of the heap

- Min heap order goes `[k'th, (k-1)'th, (k-2)th, ..., 2nd, 1st]` largest
- Elements that come after will be LARGER, so `k-1`th largest element comes next
  - i.e. if `k == 3`, then second largest element comes next, then largest element comes last
- Largest element will be at BOTTOM of the heap

Insert elements into pq and restrict `pq.size()` to k

```java
class Solution {
  int getKthLargestElement(int[] nums, int k) {
    PriorityQueue<Integer> pq = new PriorityQueue<>((a, b) -> Integer.compare(a, b));
    for (int num : nums) {
      pq.offer(num);
      if (pq.size() > k) {
        pq.poll();
      }
    }
    return pq.poll();
  }
}
```

## K'th Smallest

Use **MAX** heap of size `k` so that k'th smallest element will be at the top of the heap

- Max heap order goes `[k'th, (k-1)'th, (k-2)th, ..., 2nd, 1st]` smallest
- Elements that come after will be SMALLER, so `k-1`th smallest element comes next
  - i.e. if `k == 3`, then second smallest element comes next, then smallest element comes last
- Smallest element will be at bottom of the heap

Insert elements into pq and restrict `pq.size()` to k

```java
class Solution {
  int getKthSmallestElement(int[] nums, int k) {
    PriorityQueue<Integer> pq = new PriorityQueue<>((a, b) -> Integer.compare(b, a));
    for (int num : nums) {
      pq.offer(num);
      if (pq.size() > k) {
        pq.poll();
      }
    }
    return pq.poll();
  }
}
```

## Index Heap/Index Priority Queue

```cpp
class Solution {
public:
  int nthSuperUglyNumber(int n, std::vector<int> &primes) {
    std::vector<long long> uglyNums(n, 0);
    auto cmp = [&uglyNums, &primes](auto a, auto b) {
      return uglyNums[a.first] * primes[a.second] > uglyNums[b.first] * primes[b.second];
    };
    // pq = uglyNumsIndex, primesIndex
    std::priority_queue<std::pair<int, int>, std::vector<std::pair<int, int>>, decltype(cmp)> pq(cmp);
    for (int i = 0; i < primes.size(); ++i) {
      pq.push({0, i});
    }
    uglyNums[0] = 1;
    int i = 1;
    while (i < n) {
      auto top = pq.top();
      pq.pop();
      int currPrime = primes[top.second];
      int uglyNumsIndex = top.first;
      long long currNum = uglyNums[uglyNumsIndex] * currPrime;
      // Skip duplicates and only store unique ugly numbers
      if (currNum != uglyNums[i - 1]) {
        uglyNums[i] = currNum;
        i++;
      }
      pq.push({uglyNumsIndex + 1, top.second});
    }
    return (int) uglyNums[n - 1];
  }
};
```

```java
class Solution {
  public int nthSuperUglyNumber(int n, int[] primes) {
    long[] uglyNums = new long[n];
    // PriorityQueue stores {uglyNumsIndex, primesIndex}
    PriorityQueue<int[]> pq = new PriorityQueue<>(
      (a, b) -> Long.compare(
        uglyNums[a[0]] * primes[a[1]],
        uglyNums[b[0]] * primes[b[1]]));
    for (int i = 0; i < primes.length; i++) {
      pq.offer(new int[] { 0, i });
    }
    uglyNums[0] = 1;
    int i = 1;
    while (i < n) {
      int[] top = pq.poll();
      int primeIndex = top[1];
      int uglyIndex = top[0];
      long currNum = uglyNums[uglyIndex] * primes[primeIndex];
      // Skip duplicates
      if (currNum != uglyNums[i - 1]) {
        uglyNums[i] = currNum;
        i++;
      }
      pq.offer(new int[] { uglyIndex + 1, primeIndex });
    }
    return (int) uglyNums[n - 1];
  }
}
```

# Infinity

If only using for comparisons then `Integer.MAX_VALUE` is suitable

However if we are adding values returned by recursive calls, then `Integer.MAX_VALUE` is **NOT** suitable

- `Integer.MAX_VALUE` will overflow to `Integer.MIN_VALUE` if you add to it

Set an appropriate limit such as a couple hundred million

- `int INF = 200 * (1e6)`

Reference

- `Integer.MAX_VALUE` = `2_147_483_647` == `2^(31) - 1`
- `Integer.MIN_VALUE` = `-2_147_483_648` == `-2^(31)`

# Intervals

## Closed Intervals

In a closed interval, BOTH the lower and upper bounds are INCLUDED in the range

- i.e. the interval is INCLUSIVE at both ends

A closed interval is denoted using square brackets `[]` for both the lower and upper bounds

```tex
[a, b] = {x | a <= x <= b}
```

## Open Intervals

In an open interval, neither the lower nor the upper bound is included in the range

- i.e. the interval is EXCLUSIVE at both ends

An open interval is denoted using parentheses `()` for both the lower and upper bounds

```tex
(a, b) = {x | a < x < b}
```

## Half-Closed/Half-Open Intervals

```tex
[a, b) = {x | a <= x < b}
(a, b] = {x | a < x <= b}
```

# LeetCode Patterns

If input array is sorted:

- Binary search
- Two pointers

If asked for all permutations/subsets:

- Backtracking (include/exclude)

If given a tree:

- DFS
- BFS

If given a graph:

- DFS
- BFS

If given a linked list:

- Two pointers

If recursion is banned:

- Stack

If must solve in-place:

- Swap corresponding values
- Store one or more different values in the same pointer

If asked for maximum/minimum subarray/subset/options:

- Dynamic programming

If asked for top/least K items:

- Heap Priority Queue
- QuickSelect

If asked for common strings:

- Map
- Trie

Random

- Map/Set for O(1) time and O(n) space
- Sort input for O(Nlog(N)) time and O(1) space

# `long` or `long long` Type

`long` type for Java

- Operations on `int` are NOT promoted to `long` even if target variable is of type `long`
- Need to add `1L` into operation

```java
int a = 1000000;
int b = 1000000;

// long c = a * b; // INVALID
long c = 1L * a * b;

// long d = 1 << 40; // INVALID
long d = 1L << 40;
```

`long long` type for C++

- Operations on `int` are NOT promoted to `long long` even if target variable is of type `long long`
- Need to add `1LL` into operation

```cpp
int main() {
  int a = 1000000;
  int b = 1000000;

  // long long c = a * b; // INVALID
  long long c = 1LL * a * b;

  // long long d = 1 << 40; // INVALID
  long long d = 1LL << 40;
}
```

# Math

## Branching

To find total number of combinations where sections are INDEPENDENT of each other then we just multiply the number of combinations for each section together

- Think of tree example, if a there are 3 leaves and each leaf branches off into 2 children, then total combinations is `3*2`

No permutation/combination formula is needed

Examples

- `See: 2147.number-of-ways-to-divide-a-long-corridor`

## Brackets

Sometimes there is shitty code written like `n - i - 1`

Convert it to `n - (i + 1)` for better readability

## Combinatorics

**Permutation = ARRANGEMENT** of n (distinct or non-distinct) objects

**Combination = SELECTION** of n (distinct or non-distinct) objects

### Permutation

Definition:

- A permutation/arrangement is an **ordered** subset formed by selecting some or all of the elements of a set
- A permutation/ordered set is an **arrangement of objects** chosen from a certain set
  - The symbol `nPr` is used to denote the number of permutations of r objects chosen without repetition from a set of n distinct objects

Properties:

- **`nPn = n!`**
  - `nPn == n!/(n-n)! == n!/0! = n!/1 = n!`

#### Permutation WITH Repetition

Formula: **`n^r`**

- `n` = total number of objects in the set
- `r` = number of objects chosen from the set

#### Permutation WITHOUT Repetition

Formula: **`nPr = n!/(n-r)!`**

- `n` = total number of objects in the set
- `r` = number of objects chosen from the set

Note: `nPr == nCr * rPr`

#### Distinct Permutation

Formula: **`n!/(r1! * r2! * ... rk!)`**

If there are any items repeated:

- One/first item is repeated `r1` times
- Another/second item is repeated `r2` times
- ...
- K'th item is repeated `rk` times

Example:

- There are 12 stickers and 4 of the those stickers are identical stars and 3 are identical moons
- Number of distinct permutations = `12!/(4! * 3!)`

### Combination

Definition:

- A combination is a selection of objects from a set, in such a way that the order of the objects does NOT matter
- A combination is an **unordered** selection of r subsets from a set of n objects
  - The symbol `nCr` is used to denote the number of selections of r objects chosen without repetition from a set of n distinct objects

Properties:

- **`nC0 = 1`**
- **`nCn = 1`**
- **`nC1 = n`**
- **`nC(n-1) = n`**
  - Choose everybody except 1 / exclude 1 person
- **`nCr = nC(n-r)`**
- **`nCr = (n-1)Cr + (n-1)C(r-1)`**
  - C(n,r) == C(n-1, r) + C(n-1, r-1)
- **`(n+1)Cr = nCr + nC(r-1)`**

Example:

Choose 2 pairs from n objects: `nC2 == n! / (2! * (n - 2)!) == (n * (n - 1)) / 2 == n * (n - 1) / 2`

#### Combination WITHOUT Repetition

Formula: **`nCr = n!/((n-r)! * r!)`**

- `n` = total number of objects in the set
- `r` = number of objects chosen from the set

Note: `nCr == nPr/r! == n!/((n-r)! * r!)`

#### Combination WITH Repetition

Formula: **`(n+r-1)Cr = (n+r-1)!/(r! * (n-1)!)`**

- `n` = total number of objects in the set
- `r` = number of objects chosen from the set

#### nCr == (n-1)C(r-1) + (n-1)Cr

`nCr == (n-1)C(r-1) + (n-1)C(r)`

`nCk == (n-1)C(k-1) + (n-1)C(k)`

Suppose you want to select a group of `k` students out of `N` students, which can be done in `{N}C{k}` ways

Then for each student there are 2 possibilities:

1. Student is included from group
2. Student is excluded from group

Let out of these `N` students there exists a student `X` which will either be included/excluded in the group of those `k` students

If you **include** student `X` in the group then you have total `N-1` students left and you have to select the remaining `k-1` students, which can be done in `{N-1}C{k-1}` ways

If you **exclude** student `X` then you have total `N-1` students left and you still have to select `k` students which can be done in `{N-1}C{k}` ways

So the total number of ways of selecting `k` students out of `N` students is equal to `{N-1}C{k} + {N-1}C{k-1}`

#### Finding Total Number of Combinations

Multiply (`*`) the number of combinations of each unique subset together to find result

#### Code

##### Iterative Pascal's Triangle

```cpp
// long long mod = 1e9 + 7;
long long mod = 1'000'000'007;
std::vector<std::vector<long long>> pascal;

void createPascalsTriangle(int n) {
  // Pascal triangle
  this->pascal.resize(n + 1);
  for (int i = 0; i < n + 1; i++) {
    // Make column length 1 more than row number (i.e. row 0 == 1 column, row 1 == 2 column)
    pascal[i] = std::vector<long long>(i + 1, 1);
    // Outside edge numbers are always 1
    // nCk == (n-1)C(k-1) + (n-1)C(k)
    // nCr == (n-1)C(r-1) + (n-1)C(r)
    for (int j = 1; j < i; j++) {
      pascal[i][j] = (pascal[i - 1][j - 1] + pascal[i - 1][j]) % mod;
    }
  }
}
```

```java
long mod = 1_000_000_007;
long[][] pascal;

void createPascalsTriangle(int n) {
  // Pascal triangle
  this.pascal = new long[n + 1][];
  for (int i = 0; i < n + 1; i++) {
    // Make column length 1 more than row number (i.e. row 0 == 1 column, row 1 == 2 column)
    pascal[i] = new long[i + 1];
    Arrays.fill(pascal[i], 1);
    // Outside edge numbers are always 1
    // nCk == (n-1)C(k-1) + (n-1)C(k)
    // nCr == (n-1)C(r-1) + (n-1)C(r)
    for (int j = 1; j < i; j++) {
      pascal[i][j] = (pascal[i - 1][j - 1] + pascal[i - 1][j]) % mod;
    }
  }
}
```

##### Recursive nCr()/nCk()

```cpp
std::map<std::pair<int, int>, int> nCrMemo;
// nCr function with memoization
int nCr(int n, int k) {
  if (nCrMemo.find({n, k}) != nCrMemo.end()) {
    return nCrMemo[{n, k}];
  }
  if (k > n) {
    return nCrMemo[{n, k}] = 0;
  }
  if (k == 0 || k == n) {
    return nCrMemo[{n, k}] = 1;
  }
  // nCr = (n-1)C(r-1) + (n-1)C(r)
  return nCrMemo[{n, k}] = (nCr(n - 1, k - 1) % mod + nCr(n - 1, k) % mod) % mod;
}
```

```cpp
std::unordered_map<std::string, int> nCrMemo;
// nCr function with memoization
int nCr(int n, int k) {
  std::string key = std::to_string(n) + '_' + std::to_string(k);
  if (nCrMemo.find(key) != nCrMemo.end()) {
    return nCrMemo[key];
  }
  if (k > n) {
    return nCrMemo[key] = 0;
  }
  if (k == 0 || k == n) {
    return nCrMemo[key] = 1;
  }
  // nCr = (n-1)C(r-1) + (n-1)C(r)
  return nCrMemo[key] = (nCr(n - 1, k - 1) % mod + nCr(n - 1, k) % mod) % mod;
}
```

```java
Map<List<Integer>, Integer> memo;

int nCr(int n, int k) {
  if (nCrMemo.containsKey(new ArrayList<>(Arrays.asList(n, k)))) {
    return nCrMemo.get(new ArrayList<>(Arrays.asList(n, k)));
  }
  if (k > n) {
    nCrMemo.put(new ArrayList<>(Arrays.asList(n, k)), 0);
    return 0;
  }
  if (k == 0 || k == n) {
    nCrMemo.put(new ArrayList<>(Arrays.asList(n, k)), 1);
    return 1;
  }
  // nCr = (n-1)C(r-1) + (n-1)C(r)
  int result = (nCr(n - 1, k - 1) % mod + nCr(n - 1, k) % mod) % mod;
  nCrMemo.put(new ArrayList<>(Arrays.asList(n, k)), result);
  return result;
}
```

#### Number of Unique Combinations/Subsets Possible

To combine the number of unique combinations/subsets

```cpp
// n == number of elements in subset
long findNumCombinationsInSubset(int n) {
  long[] dp = new long[n + 1];
  dp[0] = 0; // dp[0] = 1 (IFF the empty subset counts as a valid combination)
  dp[1] = 1; // dp[1] = 2 (IFF the empty subset counts as a valid combination)
  for (int i = 2; i <= n; i++) {
    // Include/Exclude currNum with prev combination
    dp[i] = dp[i - 1] + dp[i - 2];
  }
  return dp[n];
}
```

## Digits

### Create Number Recursively

To build a number recursively (from right to left)

- Make sure to first convert `num` to a `String` first to be able to bind/bound digits

See

- 2801.count-stepping-numbers-in-range
- 2827.number-of-beautiful-integers-in-the-range

```java
for (int digit = 0; digit < 9; digit++) {
  dfs(currNum * 10 + digit);
}
```

Start with `currSum = 0`

For each `dfs()` call:

- Multiply currSum by 10 and add currValue `currSum = (currSum * 10) + currVal`

Essentially we shift digits 1 place to the left and add next digit

Example: 129.sum-root-to-leaf-numbers

```java
class Solution {
  public int sumNumbers(TreeNode root) {
    return dfs(root, 0);
  }

  private int dfs(TreeNode currNode, int currSum) {
    if (currNode == null) {
      return 0;
    }
    // When we go to each child node we shift digits over to the left
    currSum = currSum * 10 + currNode.val;
    if (currNode.left == null && currNode.right == null) {
      return currSum;
    }
    int leftSum = dfs(currNode.left, currSum);
    int rightSum = dfs(currNode.right, currSum);
    return leftSum + rightSum;
  }
}
```

### Count/Find Number of Digits in an Integer/Number

```java
int num = 1234;
int digitsInNum = (num == 0 ? 1 : 1 + ((int) Math.log10(num)));
```

```java
private int countDigits(int num) {
  if (num == 0) {
    return 1;
  }
  int numDigits = 0;
  while (num > 0) {
    numDigits++;
    num /= 10;
  }
  return numDigits;
}
```

## Division

When you divide by an amount you are finding per UNIT of the denominator

See: 857.minimum-cost-to-hire-k-workers

```java
// wage[i]/quality[i] = the expected payment PER UNIT QUALITY for each worker
double[] wageToQualityRatio;
for (int i = 0; i < quality.length; i++) {
  wageToQualityRatio[i] = new double[] { (double) wage[i] / quality[i]};
}
```

## Exponent

### Rules

```tex
2^n == 2^(n - 1) + 2^(n - 1) == 2 * 2^(n - 1) == 2^(1 + (n - 1)) == 2^n

2^n == 2^(n-1) + 2^(n-1) == 2 * 2^(n-1) == 2^(1 + (n-1)) == 2^n
```

## Factor

Factors of a number divides the original number evenly

Examples:

- 5 is a factor of 15
- 8 is a factor of 64

### Euclidean Algorithm

Euclid's Division Lemma:

- **`a = bq + r (where 0 <= r < b)`**
- Recursively apply lemma to `b` and `r` until `r = 0` (at which case `b` is gcd of original `a` and `b`)

Example 1

- gcd(105, 252)
- gcd(252, 105)
- gcd(105, 42)
- gcd(42, 21)
- gcd(21, 21)
- gcd(21, 0)

Example 2

- gcd(24, 16) = gcd(16, 24 % 16)
- gcd(16, 8) = gcd(8, 16 % 8)
- gcd(8, 0)

Note: Can use `__gcd()` in CPP/C++

```java
class Solution {
  public int gcd(int a, int b) {
    if (b == 0) {
      return a;
    }
    // % == remainder after division
    return gcd(b, a % b);
  }
}
```

```java
class Solution {
  private int gcd(int a, int b) {
    return b == 0 ? a : gcd(b, a % b);
  }
}
```

```java
private int gcd(int dividend, int divisor) {
  while (divisor != 0) {
    int remainder = dividend % divisor;
    dividend = divisor;
    divisor = remainder;
  }
  return dividend;
}
```

### Prime Factorisation Method

Every composite number (number with more than one factor) can be written as a product of prime numbers

```java
class Solution {
  public static List<Integer> primeFactors(int num) {
    List<Integer> primeFactors = new ArrayList<>();
    int factor = 2;
    while (num > 1) {
      if (num % factor == 0) {
        primeFactors.add(factor);
        num /= factor;
      } else {
        factor++;
      }
    }
    return primeFactors;
  }
}
```

```java
class Solution {
  public Set<Integer> getPrimeFactors(int num) {
    Set<Integer> primeFactors = new HashSet<>();
    int factor = 2;
    while (factor * factor <= num) {
      if (num % factor == 0) {
        primeFactors.add(factor);
        num /= factor;
      } else {
        factor += 1;
      }
    }
    // num is a prime number itself now (i.e. num == 5 in getPrimeFactors(10) == [2, 5])
    primeFactors.add(num);
    return primeFactors;
  }
}
```

### Check if number is a prime number

```java
boolean checkIsPrime(int num) {
  if (num <= 1) {
    return false;
  }
  for (int factor = 2; factor <= Math.sqrt(num); factor++) {
    if (num % factor == 0) {
      return false;
    }
  }
  return true;
}
```

## Logarithm

### Rules

```tex
y = log_a(x) == x = a^(y)
log_b(a) == ln(a)/ln(b) == log_10(a)/log_10(b)
% log_2(x) == ln(x)/ln(2) == log_10(a)/log_10(2)

ln(e) = 1
ln(1) = 0

ln(xy) = ln(x) + ln(y)
ln(x/y) = ln(x) - ln(y)
ln(x^y) = y * ln(x)
ln(e^x) = x
e^(ln(x)) = x
a^(log_a(x)) = x
```

### Closest Power of 2

```java
// log_2(x) == ln(x)/ln(2) == log_10(x)/log_10(2)
int n = 11;

// Method 1
int prevPower = Math.pow(2, Math.floor(Math.log(n)/Math.log(2))); // Closest power of 2 SMALLER than x (<=)
int nextPower = Math.pow(2, Math.ceil(Math.log(n)/Math.log(2))); // Closest power of 2 GREATER than x (>)

// Method 2
int x = (int) (Math.log(n)/Math.log(2));
int prevPower = (int) Math.pow(2, x);
int nextPower = (int) Math.pow(2, x + 1);
```

## `Math.ceil(a/b)` / `std::ceil(a/b)`

Using `Math.ceil()` or `std::ceil()` on the result of a division does **NOT** work

- E.g. `(int) Math.ceil(2/3) == 0` due to division between 2 integers always being floored/rounded down

Solution/Fix:

- `int ceil = (a / b) + ((a % b == 0) ? 0 : 1);`
- `int ceil = (a + b - 1) / b;`
- `int ceil = (a - 1) / (b + 1);`

Resources

- [Resource](https://stackoverflow.com/questions/7139382/java-rounding-up-to-an-int-using-math-ceil)

**Invalid/Incorrect**

- The following is invalid/incorrect because we are dividing two integers with each other, which always result in a rounded down integer
- Therefore the `(int) Math.ceil(a / b)` is NOT doing anything

```java
// This does NOT work (INVALID/INCORRECT)
int ceil = Math.ceil(a / b);
```

**Valid**

```java
// Method 1 (discouraged due to loss of precision when using floating point types)
int ceil = (int) Math.ceil((double) a / b);

// Method 2
int ceil = a / b + ((a % b == 0) ? 0 : 1);

// Method 3 (-1 because in case 'b' is an integer multiple of 'a') [use a = 4, b = 2 example. result should be 2 and NOT 3]
int ceil = (a + b - 1) / b; // Note: Does NOT work for b <= 0 (i.e. condition == b > 0)

// Method 4
int ceil = (a - 1) / (b + 1);
```

## Modulus (%)

`a % k = b` means when `a` is divided by `k`, the remainder is `b`

`a = qk + b`

where:

- a is the original number
- q is the quotient (an integer)
- k is the divisor
- b is the remainder

**Properties**

1. `(a + b) % mod == ((a % mod) + (b % mod)) % mod == ((a % mod) + (b % mod) + mod) % mod`
   - Note: `(a + b) % mod != (a % mod + b % mod)`, we need to wrap RHS in `% mod` again in case the sum goes above `mod`
2. `(a * b) % mod == ((a % mod) * (b % mod)) % mod`
3. `(a - b) % mod == ((a % mod) - (b % mod) + mod) % mod`
   - Note: We `+ mod` in case `(a - b)` || `((a % mod) - (b % mod))` is negative (since in some programming languages taking the modulus of a negative number `x` gives a DIFFERENT result to taking modulus of positive number `x`) i.e. in Java `(-10 % 3) == -1` BUT `(10 % 3) == 1`
4. `(a / b) % mod == ((a % mod) * (b^(-1) % mod)) % mod`

Note that `Math.max(sum1 % mod, sum2 % mod) % mod;` is **NOT** the same as `Math.max(sum1, sum2) % mod;`

- Correct version is `return (int) Math.max(sum1, sum2) % mod;`
- Make sure `sum1` and `sum2` are declared as `long` in Java or `long long` in C++ first
- Example
  - `Math.max(10 % 15, 20 % 15) % 15 == Math.max(10, 5) % 15 == 10 % 15 == 10`
  - `Math.max(10, 20) % 15 == 20 % 15 == 5`

[Resource](https://www.hackerearth.com/practice/math/number-theory/basic-number-theory-1/tutorial/)

See

- 2327.number-of-people-aware-of-a-secret
- 2998.minimum-number-of-operations-to-make-x-and-y-equal

LeetCode modulus `10^9 + 7`

- `int mod = 1_000_000_007` (Java)
- `int mod = 1'000'000'007` (CPP/C++)
- `int mod = (int) 1e9 + 7`
- `int mod = (int) Math.pow(10, 9) + 7;` (Java)
- `int mod = 1000000007`

**Example Proof**

```
(currNum + prevNum) % k = mod
currNum + prevNum = mod + q*k
prevNum = mod + q*k - currNum

Take modulo k of both sides

prevNum % k = (mod + q*k - currNum) % k
prevNum % k = (mod - currNum) % k         (note: q*k % k = 0)
prevNum = (mod - currNum + k) % k         (note: we can remove implicitly remove %k from the LHS, since it is implied/inherent from the RHS that the result will fall under the range[0..k-1])
```

### Get Digits of Number (Individually)

Gets digits of a number from left to right

```java
class Solution {
  int getDigits(int num) {
    while (num > 0) {
      int digit = num % 10;
      System.out.println(digit);
      num /= 10;
    }
  }
}
```

## Number Theory

### Operations on Even/Odd Numbers

| Operation                                | Result                               |
| ---------------------------------------- | ------------------------------------ |
| **Addition**                             |                                      |
| `Even + Even`                            | `Even`                               |
| `Odd + Odd`                              | `Even`                               |
| `Even + Odd`                             | `Odd`                                |
| `Odd + Even`                             | `Odd`                                |
| **Subtraction**                          |                                      |
| `Even - Even`                            | `Even`                               |
| `Odd - Odd`                              | `Even`                               |
| `Even - Odd`                             | `Odd`                                |
| `Odd - Even`                             | `Odd`                                |
| **Multiplication**                       |                                      |
| `Even * Even`                            | `Even`                               |
| `Odd * Odd`                              | `Odd`                                |
| `Even * Odd`                             | `Even`                               |
| **Division** (assuming integer division) |                                      |
| `Even / Even`                            | `Even` (if the result is an integer) |
| `Odd / Odd`                              | `Odd` (if the result is an integer)  |
| `Even / Odd`                             | `Even` (if the result is an integer) |
| `Odd / Even`                             | `Not an Integer` (in most cases)     |
| **Exponentiation**                       |                                      |
| `Even^Even`                              | `Even`                               |
| `Even^Odd`                               | `Even`                               |
| `Odd^Even`                               | `Odd`                                |
| `Odd^Odd`                                | `Odd`                                |

Addition:

- `Even + Even = Even`
- `Odd + Odd = Even`
- `Even + Odd = Odd`

Subtraction:

- `Even - Even = Even`
- `Odd - Odd = Even`
- `Even - Odd = Odd`
- `Odd - Even = Odd`

Multiplication:

- `Even * Even = Even`
- `Odd * Odd = Odd`
- `Even * Odd = Even`

Division (assuming integer division):

- `Even / Even = Even` (if the result is an integer)
- `Odd / Odd = Odd` (if the result is an integer)
- `Even / Odd = Even` (if the result is an integer)
- `Odd / Even = Not an integer` (in most cases)

Exponentiation:

- `Even^Even = Even`
- `Even^Odd = Even`
- `Odd^Even = Odd`
- `Odd^Odd = Odd`

## Parity (Odd/Even)

### Check if number is ODD

```cpp
// Check if number is odd
int num = 5;

if (num % 2) { // CPP/C++ feature only
  result = 1;
}

if (num % 2 == 1) {
  result = 1;
}

if ((num & 1)) { // CPP/C++ feature only
  result = 1;
}

if ((num & 1) == 1) {

}

int result = (num % 2) ? 1 : 0; // CPP/C++
int result = (num & 1) ? 1 : 0; // CPP/C++

int result = (num % 2 == 1) ? 1 : 0; // Java
int result = (num & 1 == 1) ? 1 : 0; // Java
```

## Probability

- Probability of `a` **AND** `b` == `probability(a) * probability(b)`
- Probability of `a` **OR** `b` == `probability(a) + probability(b)`

## Proof (Theorems)

If `f(k)` can be written as a sequence, then we can find the equation for `f(k)` by doing:

```tex
% Aim: Solving/Solve for f(k)
f(k) = a + b + ... + y      (1)
f(k-1) = b + c + ... + z    (2)

% Equation (1) - Equation (2)
f(k) - f(k-1) = a + z
% Rearrange to get
f(k) = f(k-1) + a + z
```

```tex
% 629.k-inverse-paris-array
f(n, k) = f(n-1, k) + f(n-1, k-1) + f(n-1, k-2) + ... + f(n-1, k-(n-1))                   (1)
f(n, k-1) = f(n-1, k-1) + f(n-1, k-2) + f(n-1, k-3) + ... + f(n-1, k-(n-1))+ f(n-1, k-n)  (2)

% Equation (1) - Equation (2)
f(n, k) - f(n, k-1) = f(n-1, k) - f(n-1, k-n)
% Rearrange to get
f(n, k) = f(n, k-1) + f(n-1, k) - f(n-1, k-n)
```

## Scientific Notation

> `aeb == a * 10^b` (where a is the significand/mantissa and b is the exponent)
>
> `1en == 1 * 10^n`

Example: `1e9 + 7 == 1 * 10^9 + 7`

## Sequences

### Arithmetic Sequence

#### Sum of AP (Arithmetic Progression)

Formula:

**`n/2 * (2a + (n-1)d)`**
**`n/2 * (a + l)`**

- `a` = First term in the sequence
- `n` = Number of elements
- `d` = Common difference between terms
- `l` = Last term of sequence

Example:

`n * (n+1) / 2` = Sum of AP of length n with difference of 1: `n, n-1, n-2, ... + 1`

```
First Term = a = 1
Difference = d = 1

Formula
= n/2 * (2*1 + (n-1) * 1)
= n/2 * (2 + n-1)
= n/2 * (n + 1)
= [n * (n+1)] / 2
```

##### Number of Subarrays

The formula `N * (N+1) / 2` is used to calculate the number of subarrays that can be formed from an array of length N

To understand how this formula works, let's first define what a subarray is

- A subarray is a contiguous sequence of elements from an array
- For example, if we have an array `[1, 2, 3, 4]`, some of its subarrays are `[1], [1, 2], [2, 3], [1, 2, 3, 4]`, etc

Now, to calculate the number of subarrays, we can start with a single element from the array and then keep adding one element at a time until we reach the end of the array

- For example, let's take an array `[1, 2, 3, 4]`
- If we start with the first element, we can form a subarray `[1]`
  - Then we can add the next element to it and form another subarray `[1, 2]`
  - We can keep adding elements this way and form subarrays `[1, 2, 3]`, `[1, 2, 3, 4]`
- Now, if we start with the second element, we can form subarrays `[2]`, `[2, 3]`, `[2, 3, 4]`
- Similarly, if we start with the third element, we can form subarrays `[3]`, `[3, 4]`
- Finally, if we start with the fourth element, we can form a single subarray `[4]`
- So, the total number of subarrays that can be formed from an array of length N is the sum of the number of subarrays that start at each element of the array

If we start with the first element, we can form N subarrays (since we can keep adding one element at a time until we reach the end)

- If we start with the second element, we can form N-1 subarrays (since we can add elements until the end of the array)
- Similarly, if we start with the third element, we can form N-2 subarrays, and so on

Therefore, the total number of subarrays is: `N + (N-1) + (N-2) + ... + 1`

- This is an arithmetic sequence with N terms and a common difference of -1
- Or an arithmetic sequence with N terms and a common difference of 1 (if you reverse it)
- We can use the formula for the sum of an arithmetic sequence to simplify this expression:
  - `sum = (N/2) * (2*N + (N-1)* -1)`
  - `    = (N/2) * (2N - N + 1)`
  - `    = (N/2) * (N+1)`

### Geometric Sequence

#### Sum of GP (Geometric Progression)

Formula:

- **`(a(1 - r^n))/(1 - r)`** (if r < 1)
- **`(a(r^n - 1))/(r - 1)`** (if r > 1)

### Greatest Common Divisor (GCD)

The greatest common divisor (GCD) [aka highest common factor (HCF)] of two or more numbers is the greatest common factor number that divides them, exactly

Example

- gcd(10, 15) = 5
- gcd(4, 8, 16) = 4

Resources

- [Resource 1](https://byjus.com/maths/greatest-common-divisor/)

# Optimisations/Optimizations

## Data Structures

Sometimes it is faster to use ARRAYS-OF-data-structures instead of 2D arrays (to avoid memory limit exceeded and time limit exceeded errors)

- `Map<Integer, Integer>[] memo` > `int[][] memo`
- `std::unordered_map<int, int> memo[26];` > `std::vector<std::vector<int>> memo`
- See: 3389.minimum-operations-to-make-character-frequencies-equal

Consider using `string` as the key of `memo` instead of storing the raw data structure

- `Map<String, Integer>` > `Map<List<Integer>, Integer>`
- Use `.toString()`
- See 638.shopping-offers.java

Cache Locality: `memo[z][y][x]` where `z < y < x`

## CPP/C+

ALWAYS use REFERENCES `&` in `for()` loops

Do NOT create initialiser lists

- E.g. Use `std::min(a, std::min(b, c))` instead of `std::min({ a, b, c})`

## Java

For-each loops are slower than using traditional for loops: `for (int i = 0; i < n; i++)` >> `for (int[] row: memo) `

`Integer[][] memo` can be faster than `int[][] memo` especially for 3D cases e.g. `Integer[][][] memo` vs `int[][][] memo`

- It is faster to check for `!= null` instead of `!= -1` (since we have to initialise with `-1` beforehand)

Division is SLOWER than Multiplication

```java
double mid = left / right;

// while (j < n && (arr[i] / arr[j]) >= mid) {
//   // ...
// }

while (j < n && arr[i] >= mid * arr[j]) {
  //...
}
```

Use Object Wrapper classes instead of Primitive classes to utilise `CustomComparator` in `Arrays.sort()`

E.g. `Character > char` and `Integer > int`

Example:

The reason the code uses Character[] instead of char[] is subtle:

```java
Character[] s = new Character[m];
//...
Arrays.sort(s, (a, b) -> { ... });
```

`Arrays.sort` has two flavors:

```java
static void sort(char[] a)                            // natural order only
static <T> void sort(T[] a, Comparator<? super T> c)  // custom comparator
```

There is no overload `Arrays.sort(char[], Comparator)`.

Custom comparators only work with object arrays, so you must use `Character[]` (a reference array) to pass a lambda.

## Cache Locality for Dynamic Programming Memoisation

> Place frequently changing variables with a LARGER RANGE as the LAST DIMENSION in `memo[][]` (i.e. use `memo[2][m][n]` instead of `memo[m][n][2]`)
> `memo[z][y][x]` where `z < y < x`

Cache Locality/Efficiency

- Modern CPUs are designed to take advantage of spatial locality by loading data into faster cache memory in blocks.
  When data that are located next to each other in memory are accessed sequentially, this can significantly speed up access times
- In `SolutionFast`, by placing the `prev` index (which changes more frequently in a typical dynamic programming recursion) as the last dimension, it potentially improves cache locality for scenarios where `k` changes less frequently than `prev`
  - This is because adjacent/consecutive recursive calls are more likely to access adjacent memory locations, especially when `k` changes less frequently than `prev` in the recursion tree
  - This is because adjacent memory locations (which are more likely to be in the same cache line) are accessed in successive recursive calls when `k` changes less frequently than `prev`

```java
// FASTER
class SolutionFast {
  int[][][] memo;
  int[] nums;

  public int maximumLength(int[] nums, int k) {
    this.nums = nums;
    int n = nums.length;
    this.memo = new int[n + 1][k + 1][n + 1];
    for (int[][] d2 : memo) {
      for (int[] row : d2) {
        Arrays.fill(row, -1);
      }
    }
    return dp(0, -1, k);
  }

  public int dp(int i, int prev, int k) {
    if (i == nums.length) {
      return memo[i][k][prev + 1] = 0;
    }
    if (memo[i][k][prev + 1] != -1) {
      return memo[i][k][prev + 1];
    }
    int take = 0;
    if (prev == -1 || nums[i] == nums[prev]) {
      take = 1 + dp(i + 1, i, k);
    } else if (k > 0) {
      take = 1 + dp(i + 1, i, k - 1);
    }
    int skip = dp(i + 1, prev, k);
    return memo[i][k][prev + 1] = Math.max(take, skip);
  }
}
```

```java
// SLOWER
class SolutionSlow {
  int[][][] memo;
  int[] nums;

  public int maximumLength(int[] nums, int k) {
    this.nums = nums;
    int n = nums.length;
    this.memo = new int[n + 1][n + 1][k + 1];
    for (int[][] d2 : memo) {
      for (int[] row : d2) {
        Arrays.fill(row, -1);
      }
    }
    return dp(0, -1, k);
  }

  public int dp(int i, int prev, int k) {
    if (i == nums.length) {
      return memo[i][prev + 1][k] = 0;
    }
    if (memo[i][prev + 1][k] != -1) {
      return memo[i][prev + 1][k];
    }
    int take = 0;
    if (prev == -1 || nums[i] == nums[prev]) {
      take = 1 + dp(i + 1, i, k);
    } else if (k > 0) {
      take = 1 + dp(i + 1, i, k - 1);
    }
    int skip = dp(i + 1, prev, k);
    return memo[i][prev + 1][k] = Math.max(take, skip);
  }
}
```

## Caching

Look at where you are doing repeated calculations (especially in recursive calls) and see if you can STORE them into an array/hashmap

- E.g. Storing the primeMask for each number beforehand in numsPrimeMask[] (to prevent repeated calculations) in 2572.count-the-number-of-square-free-subsets

# Prefix Sum

Note: `prefixSum[i]` == sum of indices BEFORE index i

| index     | 0   | 1   | 2   | 3   | 4   | 5   |
| --------- | --- | --- | --- | --- | --- | --- |
| nums      | 1   | 2   | 3   | 4   | 5   |     |
| prefixSum | 0   | 1   | 3   | 6   | 10  | 15  |

## Version 1

```java
int n = nums.length;
// prefixSum[i] = sum[0..i-1]
int[] prefixSum = new int[n + 1];
for (int i = 0; i < n; i++) {
  prefixSum[i + 1] = prefixSum[i] + nums[i];
}
```

```java
int n = nums.length;
 // suffixSum[i] = sum[i..n-1]
int[] suffixSum = new int[n + 1];
for (int i = n - 1; i >= 0; i--) {
  suffixSum[i] = suffixSum[i + 1] + nums[i];
}
```

## Version 2

```java
int n = nums.length;
int[] prefixSum = new int[n + 1];
for (int i = 1; i <= n; i++) {
  prefixSum[i] = prefixSum[i - 1] + nums[i - 1];
}
```

```java
int n = nums.length;
int[] suffixSum = new int[n + 1];
for (int i = n; i >= 1; i--) {
  suffixSum[i - 1] = suffixSum[i] + nums[i - 1];
}
```

## Get Subarray Sum Between Indices i...j (inclusive) || Get Subarray Sum Between `nums[i] to nums[j]` INCLUSIVE

```java
int sum = prefixSum[j + 1] - prefixSum[i];
```

```java
int main() {
  int[] prefixSum = new int[n + 1];
  for (int i = 0; i < n; i++) {
    prefixSum[i + 1] = prefixSum[i] + nums[i];
  }
  // ...
}

int dp() {
  //...
  int subarraySum = 0;
  if ((i + m - 1) < nums.length) { // i+m-1 - i + 1 == m
    // subarraySum of nums[i] to nums[i+m-1] INCLUSIVE
    subarraySum = prefixSum[i + m] - prefixSum[i];
  }
}
```

> For C++ can use `std::partial_sum` algorithm

```cpp
int n = nums.size()
std::vector<int> prefixSum(n + 1, 0);
// std::partial_sum(InputIt first, InputIt last, OutputIt d_first)
std::partial_sum(std::begin(nums), std::end(nums), std::begin(prefixSum) + 1); // output iterator =  tells function where to start writing the results
```

## Left Prefix Sum + Right Prefix Sum + Bottom Up DP

There are two main variations when comparing from **left** and **right**

### Version 1 - `dp[n+1]`

Store minimum cost to reach index `i` from **LEFT** i.e. from `[0 -> n-1]` inclusive

Store minimum cost to reach index `i` from **RIGHT** i.e. from `[n-1 -> 0]` inclusive

Examine minimum cost to reach index `i` from **BOTH** **LEFT** and **RIGHT**

In the `leftDP` and `rightDP` we should match the columns vertically

- Each `leftDP[i]` matches with `rightDP[i]`
  ```
  string  = "1101001"
  leftDP  = 0 1 2 2 4 4 4
  rightDP = 7 5 3 3 1 1 1
  ```

Finding final result

```java
for (int i = 0; i < n; i++) {
  result = Math.min(result, leftDP[i] + rightDP[i]);
}
```

### Version 2 - `dp[n+2]`

Store minimum cost to reach index `i` from LEFT i.e. from `[1 -> n]` inclusive

Store minimum cost to reach index `i` from RIGHT i.e. from `[n -> 1]` inclusive

In the `leftDP` and `rightDP` we should match the columns diagonally (like **`\`** and NOT `/`)

- Each `leftDP[i]` matches with `rightDP[i + 1]`

```
string  = "1101001"
leftDP  = 0 1 2 2 4 4 4 6 0
rightDP = 0 7 5 3 3 1 1 1 0
```

Finding final result

```java
for (int i = 1; i <= n; i++) {
  result = Math.min(result, leftDP[i] + rightDP[i + 1]);
}
```

Examples

- 2167.minimum-time-to-remove-all-cars-containing-illegal-goods

## Prefix Sum Average

See 2439.minimize-maximum-of-array.java

## Suffix Sum

See

- 2209.minimum-white-tiles-after-covering-with-carpets.java
- 2483.minimum-penalty-for-a-shop/2483.minimum-penalty-for-a-shop.java

# Random Trivial Knowledge

## Comparisons

If there are `n` comparisons, then there will be `n+1` elements involved

See: 978.longest-turbulent-subarray

# Ranges

## UpperBound - LowerBound (`[0:high] - [0:low]`) to get `[low:high]`

If finding range of `low = [0:low]` and `high = [0:high]` and then doing `int result = high - low`

- There is edge case where `low` is valid and NOT counted in `[0:high] - [0:low]`
- Solution/To account for this we either need to redo calculation for `low` or make the `lowerBound = [0:low-1]`

See

- 2801.count-stepping-numbers-in-range
- 2827.number-of-beautiful-integers-in-the-range

## Index

The range `[i, j]` contains/consists of `i - j + 1` elements (has a length of `i - j + 1`)

The range `(i, j]` or `[i, j)` contains/consists of `i - j` elements (has a length of `i - j`)

# Sliding Window

Sliding Window = **two pointers maintaining a contiguous window `[left, right]`**.

Core idea:

```text
EXPAND right
↓
Update window state
↓
Repair / shrink with left if needed
↓
Update answer
```

## The 4 Patterns to Memorize

| Goal                          | Pattern                      |
| ----------------------------- | ---------------------------- |
| **Longest / Maximum length**  | Shrink while **INVALID**     |
| **Shortest / Minimum length** | Shrink while **VALID**       |
| **Exactly K**                 | `atMost(K) - atMost(K - 1)`  |
| **Fixed window K**            | Keep window size exactly `K` |

For max/min inside every fixed window: use a **monotonic deque**.

## 1. Longest / Maximum Window

Use for longest substring/subarray, maximum window length, or "at most K" problems.

```java
int left = 0;
int result = 0;
for (int right = 0; right < n; right++) {
  // add right
  while (left > 0/* invalid */) {
    // remove left
    left++;
  }
  result = Math.max(result, right - left + 1);
}
```

```cpp
int left = 0;
int result = 0;

for (int right = 0; right < n; right++) {
  // add right
  while (/* invalid */) {
    // remove left
    left++;
  }
  result = std::max(result, right - left + 1);
}
```

> **LONGEST -> shrink while INVALID**

Common problems:

- LeetCode 3 - Longest Substring Without Repeating Characters
- LeetCode 424 - Longest Repeating Character Replacement
- LeetCode 1004 - Max Consecutive Ones III
- LeetCode 340 - Longest Substring with At Most K Distinct Characters

### Example - Longest Substring Without Repeating Characters

Invalid when:

```text
count[s[right]] > 1
```

```java
class Solution {
  public int lengthOfLongestSubstring(String s) {
    int left = 0;
    int result = 0;
    int[] count = new int[128];
    for (int right = 0; right < s.length(); right++) {
      count[s.charAt(right)]++;
      while (count[s.charAt(right)] > 1) {
        count[s.charAt(left)]--;
        left++;
      }
      result = Math.max(result, right - left + 1);
    }
    return result;
  }
}
```

```cpp
class Solution {
public:
  int lengthOfLongestSubstring(std::string s) {
    int left = 0;
    int result = 0;
    std::vector<int> count(128, 0);
    for (int right = 0; right < s.size(); right++) {
      count[s[right]]++;
      while (count[s[right]] > 1) {
        count[s[left]]--;
        left++;
      }
      result = std::max(result, right - left + 1);
    }
    return result;
  }
};

```

### Optimization: Store Last Seen Index

For "longest substring without repeating characters", we don't actually need to move `left` one character at a time.

Instead, remember the most recent index of every character.

For example:

```text
a b c a
0 1 2 3
```

When we see `a` at index `3`, we know the previous `a` was at index `0`.

Therefore:

```text
left = max(left, previous_a + 1)
     = max(0, 0 + 1)
```

Instead of:

```text
left++
left++
left++
```

```java
import java.util.HashMap;
import java.util.Map;

class Solution {
  public int lengthOfLongestSubstring(String s) {
    int left = 0;
    int result = 0;
    Map<Character, Integer> lastSeen = new HashMap<>();
    for (int right = 0; right < s.length(); right++) {
      char c = s.charAt(right);
      if (lastSeen.containsKey(c)) {
        left = Math.max(left, lastSeen.get(c) + 1);
      }
      lastSeen.put(c, right);
      result = Math.max(result, right - left + 1);
    }
    return result;
  }
}
```

```cpp
#include <bits/stdc++.h>

class Solution {
public:
  int lengthOfLongestSubstring(std::string s) {
    int left = 0;
    int result = 0;
    std::vector<int> lastSeen(128, -1);
    for (int right = 0; right < s.size(); right++) {
      unsigned char c = s[right];
      left = std::max(left, lastSeen[c] + 1);
      lastSeen[c] = right;
      result = std::max(result, right - left + 1);
    }
    return result;
  }
};
```

Notice the:

```java
left = Math.max(left, lastSeen.get(c) + 1);
```

rather than:

```java
left = lastSeen.get(c) + 1;
```

Why?

Because `left` should **never move backwards**.

## 2. Shortest / Minimum Window

Use for minimum length, shortest subarray, or minimum window.

```java
int left = 0;
int result = Integer.MAX_VALUE;

for (int right = 0; right < n; right++) {
  // add right
  while (/* valid */) {
    result = Math.min(result, right - left + 1);
    // remove left
    left++;
  }
}
```

```cpp
int left = 0;
int result = INT_MAX;

for (int right = 0; right < n; right++) {
    // add right
    while (/* valid */) {
      result = std::min(result, right - left + 1);
      // remove left
      left++;
    }
}
```

> **SHORTEST -> shrink while VALID**

### Example - Minimum Size Subarray Sum

LeetCode 209.Minimum Size Subarray Sum

Condition:

```text
sum >= target
```

This classic version works because **all numbers are positive**:

```text
move right -> sum increases
move left  -> sum decreases
```

```java
class Solution {
  public int minSubArrayLen(int target, int[] nums) {
    int left = 0;
    int sum = 0;
    int result = Integer.MAX_VALUE;

    for (int right = 0; right < nums.length; right++) {
      sum += nums[right];

      while (sum >= target) {
        result = Math.min(result, right - left + 1);
        sum -= nums[left];
        left++;
      }
    }

    return result == Integer.MAX_VALUE ? 0 : result;
  }
}
```

```cpp
class Solution {
public:
  int minSubArrayLen(int target, vector<int> &nums) {
    int left = 0;
    int sum = 0;
    int result = INT_MAX;

    for (int right = 0; right < nums.size(); right++) {
      sum += nums[right];

      while (sum >= target) {
        result = min(result, right - left + 1);
        sum -= nums[left];
        left++;
      }
    }

    return result == INT_MAX ? 0 : result;
  }
};
```

### Dealing/Handling with Negative Numbers

What changes with negative numbers?

The problem becomes:

Find the shortest subarray whose sum is at least target.

For arbitrary integers, the standard solution uses prefix sums + a monotonic deque.

Let

```
prefix[i] = nums[0] + nums[1] + ... + nums[i-1]
```

equal the prefix sum UP TO but NOT including `nums[i]`

Then the sum of subarray `[j, i-1]` is:

```
prefix[i] - prefix[j]
```

We want:

```txt
prefix[i] - prefix[j] >= target
```

or equivalently:

```
prefix[j] <= prefix[i] - target
```

We maintain candidate prefix indices in a deque.

```java
class Solution {
  public int minSubArrayLen(int target, int[] nums) {
    int n = nums.length;
    long[] prefixSum = new long[n + 1];
    for (int i = 0; i < n; i++) {
      prefixSum[i + 1] = prefixSum[i] + nums[i];
    }
    Deque<Integer> dq = new ArrayDeque<>();
    int result = n + 1;
    for (int i = 0; i <= n; i++) {
      // Found a valid subarray
      while (!dq.isEmpty() && prefixSum[i] - prefixSum[dq.peekFirst()] >= target) {
        result = Math.min(result, i - dq.pollFirst()); // no +1 because we are NOT including index i
      }
      // Remove earlier prefixSums that are worse: the currrent prefixSum is smaller (better for reaching target) and occurs later (gives a shorter subarray)
      while (!dq.isEmpty() && prefixSum[i] <= prefixSum[dq.peekLast()]) {
        dq.pollLast();
      }
      // offerLast because dq needs to maintain prefix indices in increasing order from front -> back.
      dq.offerLast(i);
    }
    return result == n + 1 ? 0 : result;
  }
}
```

Summary

```
nums[i] >= 0
    -> sliding window / two pointers
    -> O(n)

nums[i] can be negative
    -> prefix sum + monotonic deque
    -> O(n)
```

## 3. Fixed Window Size K

Use when every window must have exactly `k` elements.

Sometimes the window has exactly size `k`.

There is no "invalid/valid" concept that determines the size.

The window is always: `[right - k + 1, right]`

```
right - (right - k + 1) + 1
= right - right + k - 1 + 1
= k
```

Once the window exceeds size `k`, remove the leftmost element.

Template:

```java
int left = 0;

for (int right = 0; right < n; right++) {
    // add right
    if (right - left + 1 > k) {
      // remove left
      left++;
    }
    if (right - left + 1 == k) {
      // process window
    }
}
```

Common problems:

- LeetCode 567 - Permutation in String
- LeetCode 438 - Find All Anagrams in a String
- LeetCode 239 - Sliding Window Maximum

### Example - Maximum Sum of Subarray of Size K

Suppose:

```text
nums = [2,1,5,1,3,2]
k = 3
```

Windows:

```text
[2,1,5] = 8
[1,5,1] = 7
[5,1,3] = 9
[1,3,2] = 6
```

Answer: 9

```java
class Solution {
  public int maxSumSubarrayOfSizeK(int[] nums, int k) {
    int left = 0;
    int sum = 0;
    int result = Integer.MIN_VALUE;
    for (int right = 0; right < nums.length; right++) {
      sum += nums[right];
      // Window is too large
      if (right - left + 1 > k) {
        sum -= nums[left];
        left++;
      }
      // Window size is exactly k
      if (right - left + 1 == k) {
        result = Math.max(result, sum);
      }
    }
    return result;
  }
}
```

```cpp
#include <bits/stdc++.h>
using namespace std;

class Solution {
public:
  int maxSumSubarrayOfSizeK(std::vector<int> &nums, int k) {
    int left = 0;
    int sum = 0;
    int result = INT_MIN;
    for (int right = 0; right < nums.size(); right++) {
      sum += nums[right];
      // Window is too large
      if (right - left + 1 > k) {
        sum -= nums[left];
        left++;
      }
      // Window size is exactly k
      if (right - left + 1 == k) {
        result = max(result, sum);
      }
    }
    return result;
  }
};
```

## 4. At Most K

A huge pattern:

```text
maximize length
subject to constraint <= K
```

Examples:

- at most K zeros
- at most K distinct characters
- at most K replacements
- at most K odd numbers

Template:

```java
add(right);

while (constraint > k) {
  remove(left);
  left++;
}

result = Math.max(result, right - left + 1);
```

> **AT MOST K -> longest valid window**

### Example - Longest Substring with At Most K Distinct Characters

```java
import java.util.*;

class Solution {
  public int lengthOfLongestSubstringKDistinct(String s, int k) {
    int left = 0;
    int result = 0;
    Map<Character, Integer> count = new HashMap<>();
    for (int right = 0; right < s.length(); right++) {
      char rightChar = s.charAt(right);
      count.put(rightChar, count.getOrDefault(rightChar, 0) + 1);
      // Invalid if more than k distinct characters
      while (count.size() > k) {
        char leftChar = s.charAt(left);
        count.put(leftChar, count.get(leftChar) - 1);
        if (count.get(leftChar) == 0) {
          count.remove(leftChar);
        }
        left++;
      }
      result = Math.max(result, right - left + 1);
    }
    return result;
  }
}
```

```cpp
#include <bits/stdc++.h>

class Solution {
public:
  int lengthOfLongestSubstringKDistinct(std::string s, int k) {
    int left = 0;
    int result = 0;
    std::unordered_map<char, int> count;
    for (int right = 0; right < s.size(); right++) {
      char rightChar = s[right];
      count[rightChar]++;
      // Invalid if distinct characters > k
      while (count.size() > k) {
        char leftChar = s[left];
        count[leftChar]--;
        if (count[leftChar] == 0) {
          count.erase(leftChar);
        }
        left++;
      }
      result = max(result, right - left + 1);
    }
    return result;
  }
};
```

## 5. Exactly K

### At Most K vs Exactly K

This is another very important LeetCode trick.

Sometimes a problem asks:

> Number of subarrays with **exactly K** something

Sliding Window naturally handles **at most K** much more easily

Use:

```text
exactly(K) = atMost(K) - atMost(K - 1)
```

### Example - Subarrays With K Different Integers

LeetCode 992.

We want:

```text
exactly K distinct integers
```

Instead of directly counting exactly `K`, calculate:

```text
number of subarrays with at most K
-
number of subarrays with at most K - 1
```

```java
import java.util.HashMap;
import java.util.Map;

class Solution {
  public int subarraysWithKDistinct(int[] nums, int k) {
    return atMost(nums, k) - atMost(nums, k - 1);
  }

  private int atMost(int[] nums, int k) {
    if (k == 0) {
      return 0;
    }
    int left = 0;
    int result = 0;
    Map<Integer, Integer> count = new HashMap<>();
    for (int right = 0; right < nums.length; right++) {
      count.put(nums[right], count.getOrDefault(nums[right], 0) + 1);
      while (count.size() > k) {
        count.put(nums[left], count.get(nums[left]) - 1);
        if (count.get(nums[left]) == 0) {
          count.remove(nums[left]);
        }
        left++;
      }
      // Every subarray ending at right
      // starting from left..right is valid.
      //
      // Number of valid subarrays:
      // right - left + 1
      result += right - left + 1;
    }

    return result;
  }
}
```

```cpp
#include <bits/stdc++.h>
using namespace std;

class Solution {
public:
  int subarraysWithKDistinct(std::vector<int> &nums, int k) {
    return atMost(nums, k) - atMost(nums, k - 1);
  }

private:
  int atMost(std::vector<int> &nums, int k) {
    if (k == 0) {
      return 0;
    }
    int left = 0;
    int result = 0;
    std::unordered_map<int, int> count;
    for (int right = 0; right < nums.size(); right++) {
      count[nums[right]]++;
      while (count.size() > k) {
        count[nums[left]]--;
        if (count[nums[left]] == 0) {
          count.erase(nums[left]);
        }
        left++;
      }
      // Number of valid subarrays ending at right
      result += right - left + 1;
    }
    return result;
  }
};
```

## 6. Monotonic Deque (Fixed-Size Sliding Window)

Use when you need the **maximum/minimum value in every fixed-size window of size `k`**.

For maximum:

> Keep deque values in **decreasing order**.

The front is always the maximum.

---

A normal sliding window can efficiently track:

- sum
- frequency
- number of distinct values
- etc.

But what if you need:

> maximum value inside every window of size `k`

Example:

```text
nums = [1,3,-1,-3,5,3,6,7]
k = 3
```

Answer:

```text
[3,3,5,5,6,7]
```

A naive solution scans every window:

```text
[1,3,-1] -> max = 3
[3,-1,-3] -> max = 3
...
```

That is:

```text
O(nk)
```

We can do it in:

```text
O(n)
```

using a **monotonic decreasing deque**.

Maintain indices in the deque such that:

```text
nums[dq[0]] >= nums[dq[1]] >= nums[dq[2]] ...
```

Therefore:

```text
dq.front()
```

always gives the maximum value.

For example:

```text
nums = [1, 3, -1]
```

After processing:

```text
deque = [3, -1]
          ↑
        maximum
```

### Why Remove Smaller Elements?

Suppose the deque contains:

```text
[5, 3, 2]
```

and the new number is:

```text
6
```

Then:

```text
[5, 3, 2]
```

are all useless.

Why?

Because `6`:

- is larger than all of them
- is newer, so it will remain in the window longer

So we remove them:

```text
[6]
```

This is the key idea behind the monotonic deque.

### Monotonic Decreasing Deque for Maximum

```java
class Solution {
  public int[] maxSlidingWindow(int[] nums, int k) {
    int n = nums.length;
    int[] result = new int[n - k + 1];
    Deque<Integer> dq = new ArrayDeque<>();
    for (int right = 0; right < n; right++) {
      // Remove indices outside the window
      while (!dq.isEmpty() && dq.peekFirst() <= right - k) {
        dq.pollFirst();
      }
      // Remove smaller values from the back
      while (!dq.isEmpty() && nums[dq.peekLast()] <= nums[right]) {
        dq.pollLast();
      }
      // Add current index
      dq.offerLast(right);
      // Window has size k
      if (right >= k - 1) {
        result[right - k + 1] = nums[dq.peekFirst()];
      }
    }

    return result;
  }
}
```

```cpp
#include <bits/stdc++.h>

class Solution {
public:
  std::vector<int> maxSlidingWindow(std::vector<int> &nums, int k) {
    int n = nums.size();
    std::vector<int> result;
    std::deque<int> dq;
    for (int right = 0; right < n; right++) {
      // Remove indices outside the window
      while (!dq.empty() && dq.front() <= right - k) {
        dq.pop_front();
      }
      // Remove smaller values
      while (!dq.empty() && nums[dq.back()] <= nums[right]) {
        dq.pop_back();
      }
      // Add current index
      dq.push_back(right);
      // Window size is k
      if (right >= k - 1) {
        result.push_back(nums[dq.front()]);
      }
    }
    return result;
  }
};
```

Complexity:

```text
Time:  O(n)
Space: O(k)
```

Each element enters and leaves the deque at most once.

### Monotonic Increasing Deque for Minimum

For minimum, reverse the comparison:

```cpp
while (!dq.empty() && nums[dq.back()] >= nums[right]) { // Minimum
  dq.pop_back();
}
```

instead of

```cpp
while (!dq.empty() && nums[dq.back()] <= nums[right]) { // Maximum
  dq.pop_back();
}
```

### Summary

**Maximum**:

```text
decreasing deque
```

```text
[large -> small]
```

**Minimum**:

```text
increasing deque
```

```text
[small -> large]
```

## Why `right - left + 1` Counts Subarrays

When `[left, right]` is valid, the number of valid subarrays **ending at `right`** is:

```text
right - left + 1
```

## Minimum Window / Cover Problems

Some of the hardest sliding-window problems involve a window that must **contain enough of certain elements**.

### Example - Minimum Window Substring

LeetCode 76

> Given two strings s and t of lengths m and n respectively, return the minimum window substring of s such that every character in t (including duplicates) is included in the window. If there is no such substring, return the empty string ""

Given:

```text
s = "ADOBECODEBANC"
t = "ABC"
```

Answer:

```text
min substring = "BANC"
```

The window is valid when it contains all characters required by `t`.

This is still:

```text
expand right
↓
become valid
↓
shrink left while valid
↓
record smallest valid window
```

```text
expand right
↓
window becomes VALID
↓
while VALID:
  update minimum
  remove left
```

Usually maintain:

```text
need[c]   = required frequency
window[c] = current frequency
```

We also track: `formed` which tells us how many character requirements are currently satisfied.

```java
class Solution {
  public String minWindow(String s, String t) {
    if (t.length() > s.length()) {
      return "";
    }
    Map<Character, Integer> need = new HashMap<>();
    Map<Character, Integer> window = new HashMap<>();
    // Build required character frequencies
    for (char c : t.toCharArray()) {
      need.put(c, need.getOrDefault(c, 0) + 1);
    }
    int left = 0;
    // Number of character requirements currently satisfied
    int formed = 0;
    // Number of distinct character requirements
    int required = need.size();
    int bestLength = Integer.MAX_VALUE;
    int bestLeft = 0;
    for (int right = 0; right < s.length(); right++) {
      char c = s.charAt(right);
      // Add c to window
      window.put(c, window.getOrDefault(c, 0) + 1);
      // Requirement for c has just been satisfied
      if (need.containsKey(c) && window.get(c).intValue() == need.get(c).intValue()) {
        formed++;
      }
      // Window is valid
      while (formed == required) {
        // Update answer
        if (right - left + 1 < bestLength) {
          bestLength = right - left + 1;
          bestLeft = left;
        }
        // Remove s[left]
        char leftChar = s.charAt(left);
        window.put(
          leftChar,
          window.get(leftChar) - 1);
        // Removing this character broke a requirement
        if (need.containsKey(leftChar)
          && window.get(leftChar) < need.get(leftChar)) {
          formed--;
        }
        left++;
      }
    }

    return bestLength == Integer.MAX_VALUE
      ? ""
      : s.substring(bestLeft, bestLeft + bestLength);
  }
}
```

```cpp
#include <bits/stdc++.h>

class Solution {
public:
  std::string minWindow(std::string s, std::string t) {
    if (t.size() > s.size()) {
      return "";
    }
    std::unordered_map<char, int> need;
    std::unordered_map<char, int> window;
    // Required frequencies
    for (char c : t) {
      need[c]++;
    }
    int left = 0;
    int formed = 0;
    int required = need.size();
    int bestLength = INT_MAX;
    int bestLeft = 0;
    for (int right = 0; right < s.size(); right++) {
      char c = s[right];
      // Add c
      window[c]++;
      // Requirement satisfied
      if (need.count(c) && window[c] == need[c]) {
        formed++;
      }
      // Window is valid
      while (formed == required) {
        // Update best answer
        if (right - left + 1 < bestLength) {
          bestLength = right - left + 1;
          bestLeft = left;
        }
        // Remove left character
        char leftChar = s[left];
        window[leftChar]--;
        // Requirement is no longer satisfied
        if (need.count(leftChar) && window[leftChar] < need[leftChar]) {
          formed--;
        }
        left++;
      }
    }
    if (bestLength == INT_MAX) {
      return "";
    }
    return s.substr(bestLeft, bestLength);
  }
};
```

## Longest Repeating Character Replacement

LeetCode 424.

Problem:

> You can replace at most `k` characters. Find the longest substring that can become all the same character.

Example:

```text
s = "AABABBA"
k = 1
```

Answer:

```text
4
```

For a window to be valid:

```text
windowLength - maxFreqOfMostCommonChar <= k
```

because everything except the most frequent character must be replaced.

Why?

Suppose:

```text
window = "AABAB"
```

Length:

```text
5
```

Most frequent character:

```text
A -> 4
```

So we need:

```text
5 - 4 = 1
```

replacements.

```java
class Solution {
  public int characterReplacement(String s, int k) {
    int left = 0;
    int result = 0;
    int[] count = new int[26];
    int maxFrequency = 0;
    for (int right = 0; right < s.length(); right++) {
      int index = s.charAt(right) - 'A';
      count[index]++;
      maxFrequency = Math.max(maxFrequency, count[index]);
      // Characters that must be replaced
      int numReplacements = (right - left + 1) - maxFrequency;
      // Invalid
      while (numReplacements > k) {
        count[s.charAt(left) - 'A']--;
        left++;
        numReplacements = (right - left + 1) - maxFrequency;
      }
      result = Math.max(result, right - left + 1);
    }
    return result;
  }
}
```

```cpp
#include <bits/stdc++.h>

class Solution {
public:
  int characterReplacement(std::string s, int k) {
    int left = 0;
    int result = 0;
    std::vector<int> count(26, 0);
    int maxFrequency = 0;
    for (int right = 0; right < s.size(); right++) {
      int index = s[right] - 'A';
      count[index]++;
      maxFrequency = max(maxFrequency, count[index]);
      int numReplacements = (right - left + 1) - maxFrequency;
      while (numReplacements > k) {
        count[s[left] - 'A']--;
        left++;
        numReplacements = (right - left + 1) - maxFrequency;
      }
      result = max(result, right - left + 1);
    }

    return result;
  }
};
```

### Generalized

A very general way to recognize sliding window is:

```text
maximize length
subject to cost <= k
```

Examples:

```text
# zeros <= k
# distinct chars <= k
# replacements <= k
# odd numbers <= k
# bad elements <= k
```

The code almost always becomes:

```java
add(right);

while (cost > k) {
  remove(left);
  left++;
}

result = Math.max(result, right - left + 1);
```

## Count Frequencies in a Fixed Window

A common string problem is:

> Does some substring of length `k` contain the same character frequencies as target?

This shows up in:

- permutation in string
- find all anagrams
- frequency matching

Examples:

- LeetCode 567 - Permutation in String
- LeetCode 438 - Find All Anagrams in a String

The window size is fixed:

```text
window size = t.length()
```

and we maintain frequencies.

### Example Permutation in Strine

LeetCode 567. Permutation in String

> Given two strings s1 and s2, return true if s2 contains a permutation of s1, or false otherwise. In other words, return true if one of s1's permutations is the substring of s2.

```text
s1 = "ab"
s2 = "eidbaooo"
```

Return `true` because:

```text
"ba"
```

is a permutation of `"ab"`.

```java
class Solution {
  public boolean checkInclusion(String s1, String s2) {
    if (s1.length() > s2.length()) {
      return false;
    }
    int[] need = new int[26];
    int[] slidingWindow = new int[26];
    for (char ch : s1.toCharArray()) {
      need[ch - 'a']++;
    }
    int k = s1.length();
    for (int right = 0; right < s2.length(); right++) {
      // Add right
      slidingWindow[s2.charAt(right) - 'a']++;
      // Keep slidingWindow size <= k
      if (right >= k) {
        slidingWindow[s2.charAt(right - k) - 'a']--;
      }
      // Check fixed-size slidingWindow
      if (right >= k - 1 && same(need, slidingWindow)) {
        return true;
      }
    }
    return false;
  }

  private boolean same(int[] a, int[] b) {
    for (int i = 0; i < 26; i++) {
      if (a[i] != b[i]) {
        return false;
      }
    }
    return true;
  }
}
```

```cpp
#include <bits/stdc++.h>

class Solution {
public:
  bool checkInclusion(std::string s1, std::string s2) {
    if (s1.size() > s2.size()) {
      return false;
    }
    std::vector<int> need(26, 0);
    std::vector<int> window(26, 0);
    for (char &c : s1) {
      need[c - 'a']++;
    }
    int k = s1.size();
    for (int right = 0; right < s2.size(); right++) {
      // Add right
      window[s2[right] - 'a']++;
      // Remove element outside fixed-size window
      if (right >= k) {
        window[s2[right - k] - 'a']--;
      }
      if (right >= k - 1 && need == window) {
        return true;
      }
    }
    return false;
  }
};
```

## Product / Sum Constraints

Sliding window can also work for products when all values are positive.

Example:

> Number of subarrays with product less than `k`

LeetCode 713.

Because all numbers are positive:

```text
expand right -> product increases
shrink left  -> product decreases
```

That gives us the required monotonic behavior.

```java
class Solution {
  public int numSubarrayProductLessThanK(int[] nums, int k) {
    if (k <= 1) {
      return 0;
    }
    int left = 0;
    int product = 1;
    int result = 0;
    for (int right = 0; right < nums.length; right++) {
      product *= nums[right];
      // Invalid
      while (product >= k) {
        product /= nums[left];
        left++;
      }
      // Every subarray ending at right
      // and starting between left..right is valid
      result += right - left + 1;
    }
    return result;
  }
}
```

```cpp
#include <bits/stdc++.h>
using namespace std;

class Solution {
public:
  int numSubarrayProductLessThanK(vector<int> &nums, int k) {
    if (k <= 1) {
      return 0;
    }
    int left = 0;
    long long product = 1;
    int result = 0;
    for (int right = 0; right < nums.size(); right++) {
      product *= nums[right];
      while (product >= k) {
        product /= nums[left];
        left++;
      }
      result += right - left + 1;
    }
    return result;
  }
};
```

## Sliding Window Constraints/Limitations

Not every subarray problem can use Sliding Window.

For example:

```text
nums = [2, -1, 2]
```

If the condition is based on the sum, adding an element does not necessarily increase the sum.

For arbitrary integers:

```text
sum += nums[right]
```

does not guarantee monotonicity.

Likewise, removing from the left does not necessarily behave predictably.

So this:

```java
while (sum >= target) {
  ...
}
```

is not automatically valid for arbitrary positive/negative arrays.

### Rule

Classic sum-based sliding window generally requires a condition with useful monotonic behavior, such as:

```text
all numbers positive
```

When negative numbers are present, you may need:

- prefix sums
- prefix-sum + deque
- binary search
- hash maps
- monotonic stack/deque
- other techniques

## HashMap vs Array

Use an array when the values come from a small known domain.

Examples:

```text
'a' - 'z'   -> int[26]
'A' - 'Z'   -> int[26]
ASCII       -> int[128]
```

Example:

```java
int[] count = new int[26];

count[s.charAt(right) - 'a']++;
```

Use a `HashMap` when:

- values are arbitrary integers
- character set is unknown/large
- you need dynamic keys

```java
Map<Integer, Integer> count = new HashMap<>();
```

If `map.size()` represents distinct elements, remove zero-count entries:

```java
if (count.get(x) == 0) {
  count.remove(x);
}
```

## Common Mistakes

### Forgetting `+1`

Correct:

```java
right - left + 1
```

### Using `if` instead of `while`

Usually:

```java
while (invalid) {
  remove(left);
  left++;
}
```

because `left` may need to move multiple times.

### Updating at the wrong time

Longest:

```java
while (invalid) {
  remove(left);
  left++;
}
updateMax();
```

Shortest:

```java
while (valid) {
  updateMin();
  remove(left);
  left++;
}
```

### Letting `left` move backwards

With last-seen indices:

```java
left = Math.max(left, lastSeen[c] + 1);
```

### Ignoring monotonicity

Classic sum-based sliding window generally needs something like **all numbers positive**.

If negatives can appear, consider:

- prefix sums
- prefix sum + deque
- HashMap
- binary search
- other techniques

## Sliding Window Invariant

An **invariant** is a property that remains true at a particular point in the algorithm.

The key question is:

> **What is guaranteed to be true after the `while` loop?**

### Longest

```java
while (invalid) { ... }
```

After the loop:

```text
window is VALID
```

Then maximize.

### Shortest

```java
while (valid) { ... }
```

During the loop:

```text
window is VALID
```

So measure first, then shrink.

## Decision Tree

```text
Is it contiguous?
|
+-- NO -> probably not sliding window
|
+-- YES
    |
    v
Is window size fixed?
    |
    +-- YES -> fixed-size window
    |
    +-- NO
        |
        v
Longest / maximum length?
        |
        +-- YES -> shrink while INVALID
        |
        +-- NO
            |
            v
Shortest / minimum length?
            |
            +-- YES -> shrink while VALID
            |
            +-- NO
                |
                v
Counting subarrays?
                |
                +-- YES -> try "at most"
                |          exactly K =
                |          atMost(K) - atMost(K-1)
                |
                +-- NO
                    |
                    v
Need max/min in every window?
                    |
                    +-- YES -> monotonic deque
```

## Complexity

Typical sliding window:

```text
Time:  O(n)
Space: O(1) / O(k)
```

Why O(n)? `right` moves at most `n` times and `left` also moves at most `n` times.

Even with a nested `while`, total pointer movement is usually linear.

---

For a typical sliding window:

```java
for (right = 0; right < n; right++)
```

looks like `O(n)`.

Then:

```java
while (...)
```

looks like another loop.

But do **not** automatically conclude `O(n^2)`.

`left` only moves forward.

For example:

```text
right: 0 -> 1 -> 2 -> ... -> n-1
left:  0 -> 1 -> 2 -> ... -> n-1
```

Each element is:

- added once
- removed once

Therefore:

```text
Time = O(n)
```

for the normal case.

## Space Complexity

Depends on how much state the window stores.

Array

```text
O(1)
```

HashMap

```text
O(k)
```

Deque

```text
O(k)
```

for a window of size `k`.

or up to the number of distinct elements.

## Cheat Sheet

```text
LONGEST       -> Shrink while INVALID
SHORTEST      -> Shrink while VALID
AT MOST K     -> Longest valid window
EXACTLY K     -> atMost(K) - atMost(K-1)
COUNT         -> Often += right - left + 1
FIXED K       -> Remove when size > K
MAX/MIN       -> Monotonic deque
```

And always ask:

```text
1. What is my window state?
2. What makes the window invalid?
3. When do I move left?
4. When do I update the answer?
```

> The hardest part of Sliding Window is usually not the code. It is identifying the **correct window invariant**.

Sliding Window technique works when the window's state can be maintained incrementally and moving `left`/`right` has the monotonic behavior needed to discard impossible candidates.

# String

## Characters

Convert characters to integer/int index with `int index = str.charAt(0) - 'a';`

## Java

Compare strings with **`.equals()`** and NOT `==`

Convert `String` to `char[]` with `.toCharArray()`

Convert `String` to `String[]` with `.split()`

Compare character with `s.charAt(i) < s.charAt(j)`

## Substrings + Palindrome

To split a string `s` into `k` substrings (sub_1, sub_2, ..., sub_k) that are palindromic the following formula is used

- `sub_i == sub_k - i + 1`
- Note: There are NO brackets here, it is `k - 1 + 1` as is
- Note: This is mainly just fancy notation and it was purposely decided that substrings should start at index 1

Read more:

- 1147.longest-chunked-palindrome-decomposition

## Strings/Substrings

If using a sliding window on a string `s` of length `n` to find substrings of length `substrLength`

- Example: Finding substrings of length 2 from string `|h|e|l|l|o|w|o|r|l|d|`

Formula using for loop:

- `for (int i = 0; i <= n - substrLength)`
- `for (int i = 0; i < n - substrLength + 1)`

Note: Just flip it to be: `i + substrLength <= n` to be used for `s.substring(idxInclusive, idxExclusive)`

```java
for (int i = 0; i <= n - substrLength; i++) { // (i+substrLength <= n) valid when using s.substring(idxInclusive, idxExclusive)
  String tmp = s.substring(i, i + substrLength);
  //...
}
```

```java
for (int i = 0; i < n - substrLength + 1; i++) {
  String tmp = s.substring(i, i + substrLength);
  //...
}
```

## Array Indexing for Single Pass Forwards + Backwards

Use `n - i - 1` for right to left/backwards/reverse

```java
for (int i = 1; i < n; i++) {
  // Prefix
  if (s[i] != s[i - 1]) {
    prefix[i] = i + prefix[i - 1]; // i + prefix[i - 1] is the number of elements processed
  } else {
    prefix[i] = prefix[i - 1];
  }
  // Suffix
  if (s[n - i - 1] != s[n - i]) {
    suffix[n - i - 1] = i + suffix[n - i];
  } else {
    suffix[n - i - 1] = suffix[n - i];
  }
}
```

## Build Longest Common Subsequence (LCS) from Memo

```java
class Solution {
  int[][] memo; // stores LCS length for (i, j)
  String s1;
  String s2;

  public String shortestCommonSupersequence(String s1, String s2) {
    this.s1 = s1;
    this.s2 = s2;
    this.memo = new int[s1.length() + 1][s2.length() + 1];
    // Initialize memo with -1 (uncomputed)
    for (int[] row : memo) {
      Arrays.fill(row, -1);
    }
    // Compute LCS length using top-down DP
    int lcsLength = longestCommonSubSequence(0, 0);
    // Reconstruct the LCS string from the memo table
    String lcs = buildLCS(0, 0, lcsLength);
    // Build the shortest common supersequence using the LCS
    int i = 0, j = 0;
    StringBuilder sb = new StringBuilder();
    for (char c : lcs.toCharArray()) {
      while (i < s1.length() && s1.charAt(i) != c) {
        sb.append(s1.charAt(i++));
      }
      while (j < s2.length() && s2.charAt(j) != c) {
        sb.append(s2.charAt(j++));
      }
      sb.append(c);
      i++;
      j++;
    }
    sb.append(s1.substring(i)).append(s2.substring(j));
    return sb.toString();
  }

  // Top-down recursive LCS length with memoization (returns int)
  private int longestCommonSubSequence(int i, int j) {
    if (i >= s1.length() || j >= s2.length()) {
      return 0;
    }
    if (memo[i][j] != -1) {
      return memo[i][j];
    }
    if (s1.charAt(i) == s2.charAt(j)) {
      memo[i][j] = 1 + longestCommonSubSequence(i + 1, j + 1);
    } else {
      memo[i][j] = Math.max(
        longestCommonSubSequence(i + 1, j),
        longestCommonSubSequence(i, j + 1));
    }
    return memo[i][j];
  }

  /*
  1. Start at the beginning – We begin at the full problem, indices i = 0 (start of s1) and j = 0 (start of s2).
  2. While both strings have remaining characters (i < n && j < m):
    If s1[i] == s2[j]:
      This character is definitely part of the LCS because it matches in both strings.
      So we append it to the result and move diagonally: increment both i and j (move to i+1, j+1).
      This corresponds to the recursive case where memo[i][j] = 1 + memo[i+1][j+1].

    If s1[i] != s2[j]:
      The characters do not match, so we must skip one of them.
      The LCS length at (i, j) was computed as the maximum of:
        - memo[i+1][j] (skip s1[i], move down in s1)
        - memo[i][j+1] (skip s2[j], move right in s2)

    To reconstruct the optimal path, we compare these two stored lengths:
      - If memo[i+1][j] >= memo[i][j+1], the longer LCS came from skipping s1[i], so we increment i only (move down).
      - Otherwise, the longer LCS came from skipping s2[j], so we increment j only (move right).

  3. End when one index reaches the end of its string.
     At that point, the remaining characters in the other string cannot be part of the LCS (since one string is exhausted), so we stop
  */

  // Reconstruct LCS string using the computed memo table (iterative, O(n+m))
  private String buildLCS(int i, int j, int lcsLength) {
    StringBuilder lcs = new StringBuilder(lcsLength);
    while (i < s1.length() && j < s2.length()) {
      if (s1.charAt(i) == s2.charAt(j)) {
        lcs.append(s1.charAt(i));
        i++;
        j++;
      } else {
        if (memo[i + 1][j] >= memo[i][j + 1]) {
          i++;
        } else {
          j++;
        }
      }
    }
    return lcs.toString();
  }

  private String buildLCS2(int i, int j, int lcsLength) {
    StringBuilder lcs = new StringBuilder(lcsLength);
    while (i < s1.length() && j < s2.length()) {
      if (s1.charAt(i) == s2.charAt(j)) {
        lcs.append(s1.charAt(i));
        i++;
        j++;
      } else if (memo[i + 1][j] >= memo[i][j + 1]) {
        i++;
      } else {
        j++;
      }
    }
    return lcs.toString();
  }
}
```

## Longest Palindromic Substring / Longest Common Subsequence

### Bottom Up DP

#### Method 1

Note: Switching `i` to start at 0 does NOT work

```
for (int i = s.length() - 1; i >= 0; i--) {
  for(int j = i; j < n; j++) {
    //...
  }
}
```

This is because

- `i` starts at the end and moves backward.
- For each `i`, `j` starts at `i` and moves forward.

So the states are processed roughly like:

```
i = n-1: (n-1,n-1)

i = n-2: (n-2,n-2), (n-2,n-1)

i = n-3: (n-3,n-3), (n-3,n-2), (n-3,n-1)
```

#### Method 2

Reverse string `s` and compare `s` with reversed string

See

- 5.longest-palindromic-substring
- 516.longest-palindromic-subsequence
- 1143.longest-common-subsequence
- 1092.shortest-common-supersequence

```java
// Top Down
class Solution {
  int[][] memo;
  String s;

  public int longestPalindromeSubseq(String s) {
    this.s = s;
    int n = s.length();
    this.memo = new int[n + 1][n + 1];
    for (int[] row : memo) {
      Arrays.fill(row, -1);
    }
    return dp(0, s.length() - 1);
  }

  private int dp(int i, int j) {
    if (memo[i][j] != -1) {
      return memo[i][j];
    }
    if (i > j) {
      return 0;
    }
    if (i == j) {
      return 1;
    }
    int result = 0;
    if (s.charAt(i) == s.charAt(j)) {
      result = dp(i + 1, j - 1) + 2;
    } else {
      result = Math.max(dp(i + 1, j), dp(i, j - 1));
    }
    return memo[i][j] = result;
  }
}
```

```java
// Bottom Up
public int longestPalindromicSubseq(String s) {
  int n = s.length();
  int[][] dp = new int[n][n];

  for (int i = n - 1; i >= 0; i--) {
    dp[i][i] = 1;
    for (int j = i + 1; j < n; j++) {
      // s[i] == s[j] so result = 2 + longest palindrome from characters in-between characters i and j
      if (s.charAt(i) == s.charAt(j)) {
        dp[i][j] = dp[i + 1][j - 1] + 2;
      // s.charAt(i) != s.charAt(j) so find longest palindrome excluding i or excluding j
      } else {
        dp[i][j] = Math.max(dp[i + 1][j], dp[i][j - 1]);
      }
    }
  }

  return dp[0][n - 1];
}
```

```java
// StringBuilder
public int longestPalindromicSubseq(String s) {
  String r = new StringBuilder(s).reverse().toString();
  int n = s.length();
  int[][] dp = new int[n + 1][n + 1];
  for (int i = 1; i <= n; i++) {
    for (int j = 1; j <= n; j++) {
      dp[i][j] = s.charAt(i - 1) == r.charAt(j - 1) ? dp[i - 1][j - 1] + 1 : Math.max(dp[i][j - 1], dp[i - 1][j]);
    }
  }
  return dp[n][n];
}
```

```java
// Build longestPalindromicSubseq DP for all ranges of indices of string "s"
public int[][] getLongestPalindromicSubseqDP(String s) {
  int n = s.length();
  int[][] dp = new int[n][n];
  for (int i = n - 1; i >= 0; i--) {
    for (int j = i; j < n; j++) {
      int len = j - i + 1;
      if (len == 1) {
        dp[i][j] = true;
      } else if (len == 2) {
        dp[i][j] = (s.charAt(i) == s.charAt(j));
      } else {
        dp[i][j] = (s.charAt(i) == s.charAt(j)) && (dp[i + 1][j - 1]);
      }
    }
  }
  return dp;
}
```

# String Hashing

[Resource](https://cp-algorithms.com/string/string-hashing.html)

See: 3388.count-beautiful-splits-in-an-array

# Subsequence

**Subsequence = A sequence of elements (part of an array) NOT necessarily contiguous/continuous but whose relative ordering IS kept**

Examples

- 3082.find-the-sum-of-the-power-of-all-subsequences (interesting how we generate all subsequences and multiply by 2)

# Time Complexity

Trick

- Look at the dimensions/size of `memo` and multiply them together (i.e. `int[][] memo = new int[m][n] == O(M * N)`)
- Have a look `for()` loops in each recursive `dp()` call/function

Memoisation

- Example
  - `auto dp = [](int i, char left, char right) { ... }`
  - If there are 2 choices at each index in a `dp()` call, time complexity would be `O(2^N)` WITHOUT memoisation
  - WITH memoisation the time complexity is reduced to `O(N * 26 * 26);`

`O(N^2)`

- Fill up `memo[N][N]`
- Double `for()` loop

`O(2^N)`

- For each of the `N` elements in `nums[]` we have 2 choices (typically skip or include `nums[i]`)

String

- In a given string `S` of length `N`, there are `N` possible substrings of length 1, `N-1` possible substrings of length 2, `N-2` possible substrings of length 3, and so on, down to 1 possible substring of length `N`
- Therefore, the total number of possible substrings of a string `S` is: `N + (N-1) + (N-2) + ... + 1 = N * (N+1)/2 = O(N^2)`

## Dynamic Programming Time Complexity

Can figure out time complexity by looking at size of `memo` (because we need to fill `memo` up)

**HOWEVER** need to analyse time complexity of **EACH** dp state/recursive `dp()` call

**EDGE/EXCEPTION CASE**

- Say for example `memo[][]` is of size `N * K`
  - N = nums.length
  - K = numPartitionsAllowed
- In each recursive `dp(i, k)` call / each dp state, if we need to iterate over ALL of nums which costs `O(N)`
  - `for (int j = i; j < nums.length; j++)`
- Then time complexity is actually `O(N * K * N)` = `O(N^2 * K)`
- See: 1959.minimum-total-space-wasted-with-k-resizing-operations

# TreeMap

`treeMap.firstEntry()`

`treeMap.lastEntry()`

`>=` and `<=`

- `treeMap.ceilingEntry(key)`
- `treeMap.floorEntry(key)`

`>` and `<`

- `treeMap.higherEntry(key)`
- `treeMap.lowerEntry(key)`

- See: 2008.maximum-earnings-from-taxi

# TreeSet

`import java.util.TreeSet;`

Use TreeSet to get an **ordered/sorted set** to iterate over

```java
TreeSet<Integer> treeSet = new TreeSet<>((a, b) -> Integer.compare(a, b));
treeSet.add(5);
treeSet.add(10);
treeSet.add(4);
treeSet.add(2);
treeSet.add(6);
for (int num : treeSet) {
  //...
}
```

# Trie

See 212.word-search-ii.java

# Union Find

You either declare `class UnionFind` OUTSIDE of `class Solution`

Or inside `class Solution` as `private static class UnionFind`

```java
class Solution {
  private static class UnionFind {
  //...
  }
}
```

## Path Compression

Flattens the structure of the nodes in the hierarchy and links each node directly to the final root

Only in the first run of find will you traverse the whole structure

The next time you'll get a direct hit since you set the node's parent to its ultimate root

Do NOT use Path Compression if you want to analyse the parent chain of each child to ensure that a certain condition is met

See: 1724.checking-existence-of-edge-length-limited-paths-ii

## Union by Rank

Makes sure that the node with more children becomes the root of the node with less children

Therefore, less nodes need to be reassigned a new parent, hence less work

## Formula to convert matrix cell coordinate (i, j) to index number

This function converts a cell of a matrix/grid (of size `m * n`) to an index/number

Note the indices start from `0` and go to `(m * n) - 1` (left to right, top to bottom)

Note

- `m = grid.length`
- `n = grid[0].length`
- We need to use **`n`** (i.e. number of columns) to ensure formula works with non-square matrix/grids (where `grid.length != grid[0].length`)

```java
int cellToIndex(int i, int j) {
  return i * n + j;
}

int cellToIndex(int x, int y) {
  return x * n + y;
}
```

See 1138.alphabet-board-path/1138.alphabet-board-path

## Handling Strings

Use a counter variable `index` and `HashMap` to associate each string (key) to an index (value)

Union the mapped indices of strings

Examples

- 721.accounts-merge
- 737.sentence-similarity

## Connected Components

Use `boolean union()` version and check boolean result of calling `uf.union(i, j)`

Example: 947.most-stones-removed-with-same-row-or-column

- Interesting case of `return stones.length - numSeparateComponents`
- Note how we can remove all nodes of a connected component except for the LAST stone of each separate connected component (since it does not share any coordinates with other stones)
