public class Loop {

    public static boolean binarySearch(int[] nums, int target) {

        int st = 0;
        int end = nums.length - 1;

        while (st < end) {
            int mid = (st + end) / 2;
            if (target == nums[mid])
                return true;
            else if (target > nums[mid])
                st = mid + 1;
            else
                end = mid - 1;

        }
        return false;

    }

    public static void main(String[] args) {
        int[] arr = { 1, 2, 3, 4, 5 };
        int target = 9;
        System.out.print(binarySearch(arr, target));
    }
}