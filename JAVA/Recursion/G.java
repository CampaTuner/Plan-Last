import java.util.ArrayList;

public class G {

    public static String search(int[] arr, int target, int idx) {

        // base case
        if (idx >= arr.length)
            return "No";

        // self work
        if (arr[idx] == target) {
            return "Yes";
        }

        // recursive work
        return search(arr, target, idx + 1);
    }

    public static int findIndex(int[] arr, int target, int idx) {

        // base case
        if (idx >= arr.length)
            return -1;

        // self work
        if (arr[idx] == target)
            return idx;

        // recursive work
        return findIndex(arr, target, idx + 1);
    }

    public static void printIndexes(int[] arr, int target, int idx) {
        if (idx == arr.length)
            return;

        if (arr[idx] == target) {
            System.out.print(idx + ", ");
        }
        printIndexes(arr, target, idx + 1);
    }

    public static ArrayList<Integer> allIndices(int[] arr, int target, int idx) {
        ArrayList<Integer> ans = new ArrayList<>();

        // base case
        if (idx == arr.length)
            return ans; // return empty array list

        // self work
        if (arr[idx] == target) { // -> [0]
            ans.add(idx);
        }

        // recursive work
        ArrayList<Integer> smallAns = allIndices(arr, target, idx + 1); // -> [1, 3]
        ans.addAll(smallAns); // [0, 1, 3]
        return ans;
    }

    public static boolean isSorted(int[] arr, int idx) {

        if (idx == arr.length - 1)
            return true;

        if (arr[idx] > arr[idx + 1]) {
            return false;
        }

        return isSorted(arr, idx + 1);
    }

    public static int findLastIndex(int[] arr, int target, int idx) {

        if (idx >= arr.length)
            return -1;

        int lastIndex = findLastIndex(arr, target, idx + 1);

        if (lastIndex == -1) {
            if (arr[idx] == target) {
                return idx;
            } else {
                return -1;
            }
        } else {
            return lastIndex;
        }

    }

    public static void main(String[] args) {

        int[] arr = { 1, 2, 3, 2 };
        int target = 2;

        // System.out.println(search(arr, target, 0));
        // System.out.println(findIndex(arr, target, 0));
        // printIndexes(arr, target, 0);
        // System.out.println(allIndices(arr, target, 0));
        // System.out.println(isSorted(arr, 0));
        System.out.println(findLastIndex(arr, target, 0));

    }
}
