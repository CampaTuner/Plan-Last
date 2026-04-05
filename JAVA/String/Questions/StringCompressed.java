package Questions;

public class StringCompressed {

    public static String compressed(String s) {
        StringBuilder ans = new StringBuilder();
        ans.append(s.charAt(0));

        int count = 1;
        for (int i = 1; i < s.length(); i++) {
            char curr = s.charAt(i);
            char prev = s.charAt(i - 1);

            if (curr == prev) {
                count++;
            } else {
                if (count > 1)
                    ans.append(count);
                count = 1;
                ans.append(curr);
            }

        }
        if (count > 1)
            ans.append(count);
        return ans.toString();
    }

    public static void main(String[] args) {
        System.out.println(compressed("aaabbbbccddde"));
    }
}
