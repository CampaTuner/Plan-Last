public class B {

    static int factorial(int n) {

        // base case - halting condition
        if (n == 0)
            return 1;

        // smaller prob - recursive work
        // big problem - self work
        return n * factorial(n - 1);
    }

    static int fibonacci(int n) {
        if (n == 0 || n == 1) {
            return n;
        }
        return fibonacci(n - 1) + fibonacci(n - 2);
    }

    public static void main(String[] args) {
        // System.out.println(factorial(5));
        System.out.println(fibonacci(5));
    }
}
