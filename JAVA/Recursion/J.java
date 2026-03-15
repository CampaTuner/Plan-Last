public class J {
    static String[] kp = { "", "", "abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz" };

    static int best(int[] h, int idx) {

        if (idx == h.length - 1) {
            return 0;
        }

        int op1 = Math.abs(h[idx] - h[idx + 1]) + best(h, idx + 1);
        if (idx == h.length - 2) {
            return op1;
        }

        int op2 = Math.abs(h[idx] - h[idx + 2]) + best(h, idx + 2);
        return Math.min(op1, op2);
    }

    static void combination(String s, String curr) { // "23"

        if (s.length() == 0) {
            System.out.print(curr + " ");
            return;
        }

        char firstChar = s.charAt(0); // "2"
        String currString = kp[firstChar - '0']; // "abc"

        for (int i = 0; i < currString.length(); i++) {
            // f ("3", "a") | f ("3", "b") | f ("3", "c")
            combination(s.substring(1), curr + currString.charAt(i));
        }
    }

    public static void main(String[] args) {
        int[] heights = { 10, 30, 40, 20 };
        String s = "23";
        // System.out.println(best(heights, 0));
        combination(s, "");
    }
}
