import java.util.*;

public class Builder {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        StringBuilder str1 = new StringBuilder("hello");
        StringBuilder str2 = new StringBuilder(100);
        // StringBuilder st3 = new StringBuilder(sc.nextLine());
        // str1 += "";
        str1.append("World");
        str1.setCharAt(0, 'M');
        str1.insert(2, 'y');
        str1.deleteCharAt(2);
        str1.reverse().reverse();
        str1.delete(1, 4);

        System.out.println(str1);

    }
}
