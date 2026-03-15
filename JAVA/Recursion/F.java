public class F {

    public static void printArray(int[] arr, int index) {
        if (index >= arr.length)
            return;

        System.out.println(arr[index]);
        printArray(arr, index + 1);
    }

    public static int calcMax(int arr[], int i) {

        if (i >= arr.length)
            return Integer.MIN_VALUE;

        int sa = calcMax(arr, i + 1);

        return Math.max(arr[i], sa);
    }

    public static int sumOfArray(int[] arr, int idx) {
        if (idx == arr.length - 1)
            return arr[idx];

        int smallAns = sumOfArray(arr, idx + 1);
        return arr[idx] + smallAns;
    }

    public static void main(String[] args) {

        int[] arr = { 1, 2, 30, 4, 5, 0 };
        // printArray(arr, 0);
        System.out.println(calcMax(arr, 0));
        // System.out.println(sumOfArray(arr, 0));
    }
}
