public class E {

    static void printArray(int arr[]) {
        for (int ele : arr) {
            System.err.print(ele + " ");
        }
        System.err.println();
    }

    static void sortZerosAndOne(int[] arr) {
        int right = arr.length - 1;
        int left = 0;
        while (left < right) {
            if (arr[left] == 0) {
                left++;
            } else if (arr[right] == 1) {
                right--;
            } else {
                int temp = arr[left];
                arr[left] = arr[right];
                arr[right] = temp;

                left++;
                right--;
            }

        }
    }

    static void moveEvenOdd(int[] arr) {

        int left = 0;
        int right = arr.length - 1;
        while (left < right) {
            if (arr[left] % 2 == 0) {
                left++;
            } else if (arr[right] % 2 != 0) {
                right--;
            } else {
                int temp = arr[left];
                arr[left] = arr[right];
                arr[right] = temp;

                left++;
                right--;
            }
        }

    }

    static int[] squareOfEachIncreasing(int[] arr) {

        int n = arr.length;
        int ans[] = new int[n];

        int left = 0;
        int right = n - 1;

        int i = n - 1;
        while (left <= right) {

            int left_square = arr[left] * arr[left];
            int right_square = arr[right] * arr[right];

            if (left_square > right_square) {
                ans[i] = left_square;
                left++;
            } else {
                ans[i] = right_square;
                right--;
            }
            i--;
        }

        return ans;
        
    }

    public static void main(String[] args) {
        int arr[] = { -10, -3, -2, 1, 4, 5};

        printArray(arr);
        // sortZerosAndOne(arr); // { 1, 0, 1, 0, 0, 1, 1 }
        // moveEvenOdd(arr); // { 1, 3, 4, 5, 6, 8 }
        // printArray(squareOfEachIncreasing(arr)); // { -10, -3, -2, 1, 4, 5}

    }
}
