import java.util.*;

public class Basics {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        // String str = sc.nextLine(); // sc.next()
        String str = "Hello";
        System.out.println(str.charAt(1));
        System.out.println(str.length());
        System.out.println(str.indexOf('H'));
        System.out.println(str.compareTo("Hello"));
        System.out.println(str.contains("ell"));
        System.out.println(str.startsWith("He"));
        System.out.println(str.endsWith("llo"));
        System.out.println(str.toLowerCase());
        System.out.println(str.toUpperCase());
        System.out.println(str.concat(" World"));

        System.out.println(str.substring(1));
        System.out.println(str.substring(1, 4));
    }
}
