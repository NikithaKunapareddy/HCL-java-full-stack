// OOP Concepts: class, fields, methods, constructors, this, super, access modifiers

class Person {
    private String name; // private - accessible only inside Person
    protected int age;   // protected - accessible in subclasses

    Person(String name, int age) {
        this.name = name;
        this.age = age;
    }

    public String getName() {
        return name;
    }

    public void showDetails() {
        System.out.println("Name: " + name + ", Age: " + age);
    }
}

class Employee extends Person {
    String department;
    double salary;

    Employee(String name, int age, String department, double salary) {
        super(name, age); // calls Person constructor
        this.department = department;
        this.salary = salary;
    }

    public void showEmployee() {
        super.showDetails(); // calls parent method
        System.out.println("Department: " + department + ", Salary: " + salary);
    }
}

public class OopConcepts {
    public static void main(String[] args) {
        Employee e1 = new Employee("Nikita", 22, "IT", 55000);
        Employee e2 = new Employee("Ravi", 25, "HR", 42000);

        e1.showEmployee();
        System.out.println();
        e2.showEmployee();
        System.out.println("\nAccessed via getter: " + e1.getName());
    }
}
