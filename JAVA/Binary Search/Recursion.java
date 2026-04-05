public class Recursion {

    public static boolean binarySearch(int[] nums, int st, int end, int target) {

        if (st > end)
            return false;

        int mid = (st + end) / 2;

        if (target == nums[mid])
            return true;

        else if (target > nums[mid])
            return binarySearch(nums, mid + 1, end, target);

        else
            return binarySearch(nums, st, mid - 1, target);

    }

    public static void main(String[] args) {
        int[] arr = { 1, 2, 3, 4, 5 };
        int target = 3;
        System.out.print(binarySearch(arr, 0, arr.length - 1, target));
    }
}
