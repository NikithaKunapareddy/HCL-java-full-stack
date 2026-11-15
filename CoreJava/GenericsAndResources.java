import java.util.*;

// Generics (class, method, bounded types, wildcards) + try-with-resources

class Box<T> {
    private T value;

    Box(T value) {
        this.value = value;
    }

    public T getValue() {
        return value;
    }
}

class CustomResource implements AutoCloseable {
    void use() {
        System.out.println("Using custom resource...");
    }

    @Override
    public void close() {
        System.out.println("Custom resource closed automatically.");
    }
}

public class GenericsAndResources {

    // generic method with bounded type
    static <T extends Number> double sumNumbers(List<T> list) {
        double sum = 0;
        for (T n : list) {
            sum += n.doubleValue();
        }
        return sum;
    }

    // wildcard (?) - prints any list
    static void printList(List<?> list) {
        for (Object item : list) {
            System.out.print(item + " ");
        }
        System.out.println();
    }

    // upper bounded wildcard (? extends Number)
    static double average(List<? extends Number> nums) {
        return sumNumbers(nums) / nums.size();
    }

    public static void main(String[] args) {
        Box<String> textBox = new Box<>("Java Generics");
        Box<Integer> numBox = new Box<>(100);
        System.out.println("TextBox: " + textBox.getValue());
        System.out.println("NumBox: " + numBox.getValue());

        List<Integer> ints = Arrays.asList(10, 20, 30);
        List<Double> doubles = Arrays.asList(2.5, 3.5, 4.0);

        System.out.println("Sum of ints: " + sumNumbers(ints));
        System.out.println("Average of doubles: " + average(doubles));

        System.out.print("Wildcard print: ");
        printList(Arrays.asList("A", "B", "C"));

        // try-with-resources
        System.out.println();
        try (CustomResource res = new CustomResource()) {
            res.use();
        }
    }
}
