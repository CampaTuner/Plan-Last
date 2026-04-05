package Questions;

import java.util.*;

public class Palindrome {

    public static boolean isPalindrome(String s) {
        int i = 0;
        int j = s.length() - 1;

        while (i < j) {
            if (s.charAt(i) != s.charAt(j)) {
                return false;
            }
            i++;
            j--;
        }

        return true;
    }

    public static int palindromeCount(String s) {
        int n = s.length();
        int count = 0;
        for (int i = 0; i < n; i++) {
            for (int j = i; j < n; j++) {
                if (isPalindrome(s.substring(i, j + 1)))
                    count++;
            }
        }
        return count;
    }

    public static void main(String[] args) {
        System.out.println(palindromeCount("abc"));
    }
}
