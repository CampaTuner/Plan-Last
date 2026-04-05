public class StudentClass {

    // creating a new data type
    // public static class Student {
    // String name;
    // int rno;
    // double percent;
    // }

    public static class Car {
        String name;
        String type;
        int price;
    }

    public static void main(String[] args) {
        Student s1 = new Student(); // declaration
        s1.name = "Rounak"; // initialization
        s1.rno = 76;
        s1.percent = 92.5;
        System.out.println(s1.name + " " + s1.rno + " " + s1.percent);

        Student s2 = new Student();
        s2.name = "Ragav";
        s2.rno = 67;
        s2.percent = 89.5;
        System.out.println(s2.name + " " + s2.rno + " " + s2.percent);

        Car c1 = new Car();
        c1.name = "Alto";
        c1.price = 400000;
        c1.type = "hatchback";

    }
}
