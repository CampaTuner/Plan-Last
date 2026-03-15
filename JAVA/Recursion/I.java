import java.util.ArrayList;

public class I {

    public static ArrayList<String> returnSubsequence(String s) {
        ArrayList<String> ans = new ArrayList<>();
        // base case

        if (s.length() == 0) {
            ans.add(" ");
            return ans;
        }

        char curr = s.charAt(0); // a
        ArrayList<String> smallAns = returnSubsequence(s.substring(1)); // [bc, b, c, '']

        for (String ss : smallAns) {
            ans.add(ss); // [bc, b, c, '']
            ans.add(curr + ss); // abc, ab, ac, a
        }

        return ans;

    }

    public static void printSubsequence(String s, String currAns) {
    if (s.length() == 0) {
        System.out.println(currAns);
        return;
    }

    char curr = s.charAt(0);
    String remString = s.substring(1);

    // include current character
    printSubsequence(remString, currAns + curr);

    // exclude current character
    printSubsequence(remString, currAns);
}




    public static void main(String[] args) {
        String str = "abc";
        // System.out.println(returnSubsequence(str));
        printSubsequence(str, "");
    }
}
