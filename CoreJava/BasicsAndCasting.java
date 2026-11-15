import java.util.*;

// Java Platform:
// JDK = JRE + compiler (javac) & tools
// JRE = JVM + core libraries
// Flow: .java -> javac -> .class (bytecode) -> JVM executes

public class BasicsAndCasting {

    static final double PI = 3.14159; // constant

    public static void main(String[] args) {

        // primitive data types
        byte b = 10;
        short s = 200;
        int age = 21;
        long population = 1400000000L;
        float rating = 4.5f;
        double salary = 45000.75;
        char grade = 'A';
        boolean active = true;

        System.out.println("Age: " + age + ", Grade: " + grade + ", Active: " + active);
        System.out.println("PI constant: " + PI);

        // operators
        int a = 15, c = 4;
        System.out.println("Add: " + (a + c) + ", Mod: " + (a % c));
        System.out.println("a > c && active: " + (a > c && active));

        // implicit casting (widening): int -> double
        int num = 50;
        double wide = num;
        System.out.println("Widening int to double: " + wide);

        // explicit casting (narrowing): double -> int
        double price = 99.95;
        int rounded = (int) price;
        System.out.println("Narrowing double to int: " + rounded);

        // arrays
        int[] marks = {85, 90, 78, 92, 88};
        System.out.println("Marks array: " + Arrays.toString(marks));
        System.out.println("First mark: " + marks[0] + ", Length: " + marks.length);

        // byte & short usage
        int sum = b + s + (int) population % 100 + (int) rating + (int) salary;
        System.out.println("Combined sample value: " + sum);
    }
}
