package Singly;
public class B_Implementation {

    public static class Node {
        int data;
        Node next;

        Node(int data) {
            this.data = data;
        }
    }

    public static class Linklist {
        Node head = null;
        Node tail = null;
        int size = 0;

        void insertAtEnd(int val) {
            Node temp = new Node(val);
            if (head == null) {
                head = temp;
            } else {
                tail.next = temp;
            }
            tail = temp;
            size++;
        }

        void insertAtStart(int val) {
            Node temp = new Node(val);
            if (head == null) {
                head = tail = temp;
            } else {
                temp.next = head;
                head = temp;
            }
            size++;
        }

        void insertAt(int idx, int val) {
            Node new_node = new Node(val);
            Node temp = head;

            if (idx < 0 || idx > size) {
                System.out.println("Wrong Index");

            } else if (idx == size) {
                insertAtEnd(val);
                return;

            } else if (idx == 0) {
                insertAtStart(val);
                return;

            } else {
                for (int i = 1; i <= idx - 1; i++) {
                    temp = temp.next;
                }

                new_node.next = temp.next;
                temp.next = new_node;
            }
            size++;

        }

        void deleteAt(int idx) {

            if (idx == 0) {
                head = head.next;
                size--;
                return;
            }

            Node temp = head;
            for (int i = 1; i <= idx - 1; i++) {
                temp = temp.next;
            }

            temp.next = temp.next.next;

            if (idx == size) {
                tail = temp;
            }
            size--;

        }

        int getAt(int idx) {

            if (idx < 0 || idx > size) {
                return -1;
            }

            Node temp = head;
            for (int i = 1; i <= idx; i++) {
                temp = temp.next;
            }
            return temp.data;

        }

        void display() {
            Node temp = head;
            while (temp != null) {
                System.out.print(temp.data + " ");
                temp = temp.next;
            }
            System.out.println();
        }

        int size() {
            int count = 0;
            Node temp = head;
            while (temp != null) {
                count++;
                temp = temp.next;
            }
            return count;
        }
    
    }

    public static void main(String[] args) {
        Linklist ll = new Linklist();

        ll.insertAtEnd(1);
        ll.insertAtEnd(2);
        ll.insertAtEnd(3);

        ll.display();

        // System.out.println("size: " + ll.size());

        // ll.insertAtEnd(4);
        // ll.insertAtStart(12);
        // ll.insertAtEnd(0);
        // ll.display();

        // ll.insertAt(30, 45);
        // ll.display();

        // System.out.println(ll.getAt(3));
        // System.out.println(ll.getAt(0));

        ll.deleteAt(1);
        ll.display();

    }
}
