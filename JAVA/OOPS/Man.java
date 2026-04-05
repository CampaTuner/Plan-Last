public class Man {
    String name;
    int age;
    final String school = "OHS";
    private static int noOfHumans = 0;

    public Man() { // Default Constructor
        name = "Unknown";
        age = 0;
    }

    public Man(String name, int age) { // Parameterized Constructor
        this.name = name;
        this.age = age;
        noOfHumans++;
    }

    public Man(Man c) { // Copy Constructor
        this.name = c.name;
        this.age = c.age;
    }

    static public int getNoOfMans() {
        return noOfHumans;
    }

    static {
        System.out.println("inside Static Method");
    }

    // Method to display data
    void display() {
        System.out.println("Name: " + name);
        System.out.println("Age: " + age);
        System.out.println("School: " + school);
        System.out.println("-------------------");
    }
}
