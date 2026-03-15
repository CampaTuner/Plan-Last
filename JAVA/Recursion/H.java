public class H {

    // using for loop
    public static String removeAFor(String str) {
        String ans = "";

        for (int i = 0; i < str.length(); i++) {
            if (str.charAt(i) != 'a') {
                ans += str.charAt(i);
            }
        }

        return ans;
    }

    // using recursion with idx
    public static String removeA(String str, int idx) {
        // 1.dbcx 2.adbx
        String ans = "";
        // base case
        if (idx >= str.length())
            return ans;

        // recursive case
        String smallAns = removeA(str, idx + 1); // 1. bcx 2. bcx

        // self work
        if (str.charAt(idx) != 'a') {
            ans = str.charAt(idx) + smallAns; // 1. d + bcx
        } else {
            ans = smallAns; // 2. bcx
        }

        return ans;
    }

    // using recursion no idx
    public static String removeA(String str) {

        if (str.length() == 0) {
            return "";
        }

        String smallAns = removeA(str.substring(1));

        if (str.charAt(0) != 'a') {
            return str.charAt(0) + smallAns; // (n)
        } else {
            return smallAns;
        }
    }

    // reverse a string
    public static String reverse(String str) {
        if (str.length() == 0)
            return "";

        String smallAns = reverse(str.substring(1));
        return smallAns + str.charAt(0);
    }

    // string palindrom or not - with 'l' and 'r'
    public static boolean isPalindrom(String str, int l, int r) {

        if (l >= r) {
            return true;
        }
        boolean smallAns = isPalindrom(str, l + 1, r - 1);
        return smallAns && str.charAt(l) == str.charAt(r);
    }

    // string palindrom
    public static boolean isPalindrom(String str) {

        if (str.length() <= 1) {
            return true;
        }
        boolean smallAns = isPalindrom(str.substring(1, str.length() - 1));
        return smallAns && str.charAt(0) == str.charAt(str.length() - 1);
    }

    // integer palindrom - loop
    public static boolean isPalindrom(int num) {
        int rev = 0;
        int temp = num;
        int base = 10;

        while (temp != 0) {
            int rem = temp % 10;
            rev = (rev * base) + rem;
            temp /= 10;
        }

        return rev == num;
    }

    // reverse a number
    public static int reverse(int num, int rev) {
        if (num == 0)
            return rev;

        return reverse(num / 10, rev * 10 + num % 10);
    }

    public static void main(String[] args) {
        String str = "LEVEL";
        int num = 1111;
        // System.out.println(removeAFor(str)); // For Loop
        // System.out.println(removeA(str, 0)); // recursion - with idx
        // System.out.println(removeA(str)); // recursion - no idx
        // System.out.println(reverse(str)); // reccursion - no idx
        // System.out.println(isPalindrom(str, 0, str.length() - 1)); // recursion
        // System.out.println(isPalindrom(str)); // recursion - no idx

        // System.out.println(isPalindrom(num)); // For loop
        System.out.println(reverse(num, 0) == num);
    }
}