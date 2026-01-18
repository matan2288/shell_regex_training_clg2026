public class MyClass {
    public static void main(String[] args) {
        int sum = 0;
        for(int i = 1; i <= 10; i++) {
            sum += i;
            System.out.println("Current sum: " + sum);
        }
        System.out.println("Final sum: " + sum);
    }
}
