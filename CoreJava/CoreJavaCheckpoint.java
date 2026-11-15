import java.util.*;

// Assessment 1: Core Java Checkpoint
// Covers: Fundamentals, OOP design, Exception Handling, Collections

class InvalidCourseException extends Exception {
    InvalidCourseException(String msg) {
        super(msg);
    }
}

interface Enrollable {
    void enroll(String course) throws InvalidCourseException;
}

class Learner implements Enrollable {
    int id;
    String name;
    List<String> courses = new ArrayList<>();

    Learner(int id, String name) {
        this.id = id;
        this.name = name;
    }

    @Override
    public void enroll(String course) throws InvalidCourseException {
        if (course == null || course.trim().isEmpty()) {
            throw new InvalidCourseException("Course name cannot be empty");
        }
        courses.add(course);
    }

    @Override
    public String toString() {
        return "ID: " + id + " | " + name + " | Courses: " + courses;
    }
}

public class CoreJavaCheckpoint {
    public static void main(String[] args) {
        Map<Integer, Learner> learners = new HashMap<>();

        Learner l1 = new Learner(101, "Nikita");
        Learner l2 = new Learner(102, "Arjun");
        Learner l3 = new Learner(103, "Priya");

        try {
            l1.enroll("Core Java");
            l1.enroll("SQL");
            l2.enroll("Core Java");
            l3.enroll("Git & Maven");
            l3.enroll(""); // triggers custom exception
        } catch (InvalidCourseException e) {
            System.out.println("Enrollment error: " + e.getMessage());
        }

        learners.put(l1.id, l1);
        learners.put(l2.id, l2);
        learners.put(l3.id, l3);

        System.out.println("\n-- All Learners --");
        for (Learner l : learners.values()) {
            System.out.println(l);
        }

        // sort learners by number of courses descending
        List<Learner> sorted = new ArrayList<>(learners.values());
        sorted.sort((a, b) -> Integer.compare(b.courses.size(), a.courses.size()));

        System.out.println("\n-- Sorted by Course Count --");
        for (Learner l : sorted) {
            System.out.println(l);
        }
    }
}
