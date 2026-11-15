import java.util.*;

// Collections: List, Set, Map, Queue, Comparable, Comparator, iteration patterns

class StudentItem implements Comparable<StudentItem> {
    int id;
    String name;
    int marks;

    StudentItem(int id, String name, int marks) {
        this.id = id;
        this.name = name;
        this.marks = marks;
    }

    // natural ordering by id
    @Override
    public int compareTo(StudentItem other) {
        return Integer.compare(this.id, other.id);
    }

    @Override
    public String toString() {
        return id + " - " + name + " (" + marks + ")";
    }
}

public class CollectionsDemo {
    public static void main(String[] args) {

        // ArrayList (fast random access) vs LinkedList (fast insert/delete at ends)
        List<String> names = new ArrayList<>();
        names.add("Ravi");
        names.add("Kiran");
        names.add("Ravi"); // duplicates allowed
        System.out.println("ArrayList: " + names);

        // HashSet (no duplicates, unordered) vs TreeSet (sorted)
        Set<String> uniqueNames = new HashSet<>(names);
        Set<String> sortedNames = new TreeSet<>(names);
        System.out.println("HashSet: " + uniqueNames);
        System.out.println("TreeSet: " + sortedNames);

        // HashMap (O(1) lookup, unordered) vs TreeMap (sorted by key)
        Map<String, Integer> scores = new HashMap<>();
        scores.put("Ravi", 88);
        scores.put("Arjun", 92);
        scores.put("Kiran", 75);
        System.out.println("HashMap: " + scores);

        Map<String, Integer> sortedScores = new TreeMap<>(scores);
        System.out.println("TreeMap: " + sortedScores);

        // Queue
        Queue<String> queue = new LinkedList<>();
        queue.offer("Task1");
        queue.offer("Task2");
        queue.offer("Task3");
        System.out.println("Queue poll: " + queue.poll() + ", Remaining: " + queue);

        // Comparable and Comparator
        List<StudentItem> students = new ArrayList<>();
        students.add(new StudentItem(3, "Sai", 84));
        students.add(new StudentItem(1, "Nikita", 95));
        students.add(new StudentItem(2, "Teja", 78));

        Collections.sort(students);
        System.out.println("\nSorted by ID (Comparable): " + students);

        students.sort(Comparator.comparingInt(s -> s.marks));
        System.out.println("Sorted by Marks (Comparator): " + students);

        // Iteration patterns: Iterator and enhanced for
        System.out.print("\nUsing Iterator: ");
        Iterator<String> it = names.iterator();
        while (it.hasNext()) {
            System.out.print(it.next() + " ");
        }

        System.out.print("\nUsing Map entrySet: ");
        for (Map.Entry<String, Integer> entry : sortedScores.entrySet()) {
            System.out.print(entry.getKey() + "=" + entry.getValue() + " ");
        }
        System.out.println();
    }
}
