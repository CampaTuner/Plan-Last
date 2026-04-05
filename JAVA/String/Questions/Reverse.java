package Questions;

import java.util.*;

public class Reverse {

    public static String reverse(String s) {
        StringBuilder sb = new StringBuilder(s);
        int i = 0;
        int j = sb.length() - 1;

        while (i < j) {
            char temp = sb.charAt(i);
            sb.setCharAt(i, sb.charAt(j));
            sb.setCharAt(j, temp);

            i++;
            j--;
        }

        return sb.toString();
    }

    public static String reverseSentence(String s) {
        StringBuilder word = new StringBuilder();
        StringBuilder ans = new StringBuilder();

        int n = s.length();

        for (int i = 0; i < n; i++) {
            if (s.charAt(i) != ' ') {
                word.append(s.charAt(i));
            } else {
                ans.append(reverse(word.toString())).append(" ");
                word.setLength(0);
            }
        }
        ans.append(reverse(word.toString()));

        return ans.toString();

    }

    public static void main(String[] args) {
        System.out.println(reverseSentence("I am a Educator."));
    }
}
