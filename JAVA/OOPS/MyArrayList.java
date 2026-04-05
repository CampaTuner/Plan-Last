import java.util.Arrays;

public class MyArrayList {

    public static class ArrayList {
        int[] arr = new int[1];
        int idx = 0;

        public void add(int ele) {
            if (idx == arr.length) {
                arr = Arrays.copyOf(arr, arr.length * 2);
            }
            arr[idx++] = ele;
        }

        public void set(int idx, int val) {
            arr[idx] = val;
        }

        @Override
        public String toString() {
            StringBuilder sb = new StringBuilder();
            sb.append("[");

            for (int i = 0; i < idx; i++) {
                sb.append(arr[i]);
                if (i != idx - 1) {
                    sb.append(", ");
                }
            }

            sb.append("]");
            return sb.toString();
        }

        public int size() {
            return --idx;
        }
    }

    public static void main(String[] args) {
        ArrayList arr = new ArrayList();

        arr.add(1);
        arr.add(2);
        arr.add(3);

        System.out.println(arr);

        arr.set(1, 20);

        System.out.println(arr);

    }
}