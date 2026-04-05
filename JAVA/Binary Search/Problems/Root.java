package Problems;

public class Root {

    public static int sqrt(int num) {

        int st = 1;
        int end = num / 2;

        int ans = -1;

        while (st <= end) {
            int mid = st + (end - st) / 2;
            if (mid * mid < num) {
                ans = mid;
                st = mid + 1;
            } else if (mid * mid > num) {
                end = mid - 1;
            } else {
                return mid;
            }
        }
        return ans;
    }

    public static double sqrtThreePrecision(int num) {
        return 3.3;
    }

    public static void main(String[] args) {
        System.out.println(sqrt(37));
        System.out.println(sqrtThreePrecision(37));
    }

}
