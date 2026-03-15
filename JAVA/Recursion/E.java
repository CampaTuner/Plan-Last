public class E {

    public static int GCDA(int x, int y) {
        // Time Complexity = O(min(x, y))
        for (int i = 2; i <= Math.min(x, y); i++) {
            if (x % i == 0 && y % i == 0) {
                return i;
            }
        }

        return 1;
    }

    public static int GCDB(int x, int y) {

        while (x % y != 0) {
            int rem = x % y;
            x = y;
            y = rem;
        }

        return y;

    }

    public static int GCDC(int x, int y) {
        // Euclid's Algorithm
        if (y == 0)
            return x;

        return GCDC(y, x % y);
    }

    public static void main(String[] args) {
        System.out.println(GCDA(24, 15));
        System.out.println(GCDB(24, 6));
        System.out.println(GCDC(0, 12));
    }
}
