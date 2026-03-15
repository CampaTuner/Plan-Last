public class C {

    public static int sumOfDigit(int n) {
        if (n <= 1) {
            return n;
        }

        int lastDigit = n % 10;
        return lastDigit + sumOfDigit(n / 10);
    }

    public static int countOfDigit(int n) {
        if (n <= 1) {
            return 1;
        }

        return 1 + countOfDigit(n / 10);
    }

    public static int pow(int p, int q) {
        if (q == 0)
            return 1;
        return p * pow(p, --q);
    }

    public static int powOptimized(int p, int q) {
        if (q == 0)
            return 1;

        int sPow = powOptimized(p, q / 2);
        if (q % 2 == 0) { // even
            return sPow * sPow;
        }
        return sPow * sPow * p; // odd        
    }

    public static void main(String[] args) {
        // System.out.println(sumOfDigit(123));
        // System.out.println(countOfDigit(1));
        // System.out.println(pow(2, 4));
        System.out.println(powOptimized(2, 5));
    }
}
