public class SubsString {

    static void output() {
        String s = "physics";
        for (int i = 2; i < 4; i++) {
            System.out.print(s.substring(i));
        }
    }

    static void printSubsString(String s) {
        for (int i = 0; i < s.length(); i++) {
            for (int j = i; j < s.length(); j++) {
                System.out.print(s.substring(i, j + 1) + " ");
            }
        }
    }

    public static void main(String[] args) {
        // output();
        // printSubsString("abc");
    }
}
