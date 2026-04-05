package Leetcode;

import java.lang.reflect.Array;
import java.util.Arrays;

public class StringQ {

    public static boolean canBeEqualI(String s1, String s2) {
        if ((s1.charAt(0) == s2.charAt(0) || s1.charAt(0) == s2.charAt(2))
                && (s1.charAt(2) == s2.charAt(0) || s1.charAt(2) == s2.charAt(2))
                && (s1.charAt(1) == s2.charAt(1) || s1.charAt(1) == s2.charAt(3))
                && (s1.charAt(3) == s2.charAt(1) || s1.charAt(3) == s2.charAt(3))

        ) {
            return true;
        }
        return false;
    }

    public static boolean canBeEqualIIBruteForce(String s1, String s2) {

        int n = s2.length();
        boolean[] used = new boolean[n];

        for (int i = 0; i < n; i++) {
            boolean is_present = false;

            int start = (i % 2 == 0) ? 0 : 1;
            for (int j = start; j < n; j += 2) {
                if (!used[j] && s2.charAt(i) == s1.charAt(j)) {
                    used[j] = true;
                    is_present = true;
                    break;
                }
            }

            if (!is_present) {
                return false;
            }

        }

        return true;
    }

    public static boolean canBeEqualII(String s1, String s2) {
        int[] even1 = new int[26];
        int[] even2 = new int[26];
        int[] odd1 = new int[26];
        int[] odd2 = new int[26];

        for (int i = 0; i < s2.length(); i++) {
            if (i % 2 == 0) {
                even1[s1.charAt(i) - 'a']++;
                even2[s2.charAt(i) - 'a']++;
            } else {
                odd1[s1.charAt(i) - 'a']++;
                odd2[s2.charAt(i) - 'a']++;
            }
        }

        return Arrays.equals(even1, even2) && Arrays.equals(odd1, odd2);

    }

    public static boolean isSubsequence(String s, String t) {
        int i = 0;
        int j = 0;

        if (s.length() == 0)
            return true;

        while (j < t.length()) {
            if (s.charAt(i) == t.charAt(j)) {
                i++;
                j++;
            } else {
                j++;
            }
        }

        return i >= s.length();

    }

    public static void main(String[] args) {
        String s1 = "abc";
        String s2 = "asbdsac";

        // System.out.println(canBeEqualI(s1, s2));
        // System.out.println(canBeEqualIIBruteForce(s1, s2));
        // System.out.println(canBeEqualII(s1, s2));
        System.out.println(isSubsequence(s1, s2));
    }
}
