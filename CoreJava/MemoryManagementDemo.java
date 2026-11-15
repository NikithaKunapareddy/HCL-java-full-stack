// Memory Management: Stack vs Heap, Garbage Collection basics, common pitfalls

class SampleObject {
    String label;

    SampleObject(String label) {
        this.label = label;
    }
}

public class MemoryManagementDemo {

    // Stack stores local primitives and object references
    // Heap stores actual objects created with 'new'
    static void createLocalObject() {
        int localCount = 10; // stored on stack
        SampleObject temp = new SampleObject("TempObj"); // reference on stack, object on heap
        System.out.println("Inside method: " + temp.label + ", count=" + localCount);
        // once method returns, 'temp' goes out of scope -> eligible for GC
    }

    public static void main(String[] args) {
        createLocalObject();

        SampleObject obj1 = new SampleObject("First");
        SampleObject obj2 = new SampleObject("Second");

        System.out.println("obj1: " + obj1.label + ", obj2: " + obj2.label);

        // nulling reference makes "First" eligible for garbage collection
        obj1 = null;

        // reassigning obj2 makes "Second" eligible for GC
        obj2 = new SampleObject("Third");
        System.out.println("obj2 now points to: " + obj2.label);

        // requesting GC (JVM decides when to actually run it)
        System.gc();

        // Check heap memory stats
        Runtime rt = Runtime.getRuntime();
        long totalMB = rt.totalMemory() / (1024 * 1024);
        long freeMB = rt.freeMemory() / (1024 * 1024);
        System.out.println("Heap -> Total: " + totalMB + " MB, Free: " + freeMB + " MB");
    }
}
