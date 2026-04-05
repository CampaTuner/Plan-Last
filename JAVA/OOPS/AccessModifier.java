public class AccessModifier {
    public static void main(String[] args) {
        Car c1 = new Car();

        c1.name = "Alto";
        // c1.price = 12; 

        c1.setPrice(3);

        System.out.println(c1.getPrice());
    }
}
