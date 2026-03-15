public class A {

    public static void pritIncreasing(int n) {
        if (n == 1) { // base case - halting condition
            System.out.println(1);
            return;
        }
        pritIncreasing(n - 1); // recursive work
        System.out.println(n); // self work
    }

    public static void printDecreasing(int n) {
        if (n == 1) { // base case - halting condition
            System.out.println(1);
            return;
        }
        System.out.println(n); // self work
        printDecreasing(n - 1); // recursive work
    }

    public static void main(String[] args) {
        // pritIncreasing(5);
        printDecreasing(5);

    }

}