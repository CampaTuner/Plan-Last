import java.util.Scanner;

public class Concat {
    public static void main(String[] args) {
         Scanner sc = new Scanner(System.in);

        // String str = sc.nextLine(); // sc.next()
        String str = "abc";
        // str = str + "def";
        str += "def";
        str += 'r';
        str += 1;
        System.out.println(str);
    }
}
