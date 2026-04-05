package Problems;

public class RacingTrack {

    public static boolean isPossible(int[] a, int k, int dist) {
        int kidsPlaced = 1;
        int lastKid = a[0];

        for (int i = 1; i < a.length; i++) {
            if (a[i] - lastKid >= dist) {
                kidsPlaced++;
                lastKid = a[i];
            }
        }

        return kidsPlaced >= k;
    }

    public static int raceTrack(int[] a, int k) {
        if (k > a.length)
            return -1;

        int st = 0;
        int end = a[a.length - 1] - a[0];
        int ans = 0;

        while (st <= end) {
            int mid = st + (end - st) / 2;
            if (isPossible(a, k, mid)) {
                ans = mid;
                st = mid + 1;
            } else {
                end = mid - 1;
            }
        }

        return ans;
    }

    public static void main(String[] args) {
        int[] positions = { 1, 2, 4, 8, 90 };
        int k = 3;

        System.out.println(raceTrack(positions, k));
    }
}
