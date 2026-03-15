public class D {

    public static void printMuliples(int num, int k) {

        if (k == 0) {
            return;
        }

        printMuliples(num, k - 1);
        System.out.print(num * k + ", ");
    }

    public static int alternateSum(int n) {
        if (n == 0)
            return 0;

        int smallSum = alternateSum(n - 1);

        if (n % 2 == 0)
            return smallSum - n;

        return smallSum + n;
    }

    public static void main(String[] args) {
        // printMuliples(12, 1);
        // System.out.println(alternateSum(1000));
    }
}
