import java.util.List;
import java.util.Map;

public class main {
    public static void main(String[] args) {
        List<String> courses = List.of("Java", "Python", "Database Systems");
        Map<String, String> students = Map.of(
                "STU101", "  Anaya Sharma  ",
                "STU102", "   "
        );

        System.out.println("=".repeat(45));
        System.out.println("Welcome to the Student Registration System!");
        System.out.println("=".repeat(45));

        System.out.println("\nAvailable courses:");
        String.join("\n", courses)
                .lines()
                .forEach(course -> System.out.println("- " + course));

        String studentId = "STU101";
        String studentName = students.get(studentId);
        System.out.println("\nStudent details:");
        System.out.println("ID: " + studentId);
        System.out.println("Name: " + studentName.strip());

        String blankName = students.get("STU102");
        System.out.println("Is STU102's name blank? " + blankName.isBlank());

        System.out.println("\nImmutable collection examples:");
        try {
            courses.add("Cybersecurity");
        } catch (UnsupportedOperationException exception) {
            System.out.println(exception.getClass().getSimpleName()
                    + ": List.of() creates an immutable list; courses cannot be added.");
        }

        try {
            students.put(studentId, "Anaya");
        } catch (UnsupportedOperationException exception) {
            System.out.println(exception.getClass().getSimpleName()
                    + ": Map.of() creates an immutable map; student names cannot be updated.");
        }
    }
}