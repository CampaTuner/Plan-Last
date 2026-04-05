public class Interning_New {
    public static void main(String[] args) {
        String s1 = "Hello";
        String s2 = "Hello";
        String s3 = new String("Hello");
        // s1 = "Mello";
        // System.out.println(s1);

        System.out.println(s1 == s2);
        System.out.println(s1 == s3);
        // System.out.println(s.equals(x));

    }
}

