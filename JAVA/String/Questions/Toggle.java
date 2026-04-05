package Questions;

public class Toggle {

    static void toggleWithBuider() {
        StringBuilder st = new StringBuilder("PhysICS wALlAh");

        for (int i = 0; i < st.length(); i++) {
            char ch = st.charAt(i);
            if (ch >= 'a' && ch <= 'z') {
                st.setCharAt(i, (char) (ch - 32));
            } else if (ch >= 'A' && ch <= 'Z') {
                st.setCharAt(i, (char) (ch + 32));
            }
        }

        System.out.println(st);
    }

    static void toggleWithOutBuider() {
        String st = new String("PhysICS wALlAh");
        // StringBuilder st1 = new StringBuilder(st); // better way

        for (int i = 0; i < st.length(); i++) {
            char ch = st.charAt(i);
            if (ch >= 'a' && ch <= 'z') {
                // rounak - ro + U + nak
                st = st.substring(0, i) + (char) (ch - 32) + st.substring(i + 1);
            } else if (ch >= 'A' && ch <= 'Z') {
                // rounak - RO + u + NAK
                st = st.substring(0, i) + (char) (ch + 32) + st.substring(i + 1);
            }
        }

        System.out.println(st);
    }

    public static void main(String[] args) {
        toggleWithBuider();
        toggleWithOutBuider();
    }
}
