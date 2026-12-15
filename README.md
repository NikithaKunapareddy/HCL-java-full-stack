# Java Full-Stack Learning

![Java](https://img.shields.io/badge/Java-8--21-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Git](https://img.shields.io/badge/Git-Version%20Control-F05032?style=for-the-badge&logo=git&logoColor=white)
![OOP](https://img.shields.io/badge/Core%20Java-OOP%20%26%20Collections-007396?style=for-the-badge)
![Streams](https://img.shields.io/badge/Modern%20Java-Lambdas%20%26%20Streams-2EA44F?style=for-the-badge)
![Concurrency](https://img.shields.io/badge/Async-CompletableFuture-6F42C1?style=for-the-badge)

A structured collection of hands-on exercises covering **Core Java**, **Modern Java (8–21)**, **Multithreading & Async**, **Git**, and **SQL**. Each topic is organized into focused folders with runnable examples.

---

## Syllabus & Topics Covered

### 1. Core Java Fundamentals
- **Platform & Language Basics**: JVM, JRE, JDK, compilation/execution flow, primitives, arrays, constants, operators, and type casting
- **Control Flow**: `if`/`else`, `switch`, `while`, `for`, enhanced `for`, `break`, and `continue`
- **OOP Concepts**: Classes, fields, methods, constructors, `this`, `super`, and access modifiers
- **Inheritance & Polymorphism**: Interfaces, abstract classes, method overloading, and method overriding
- **Exception Handling**: `try-catch-finally`, `throw` vs `throws`, checked vs unchecked, and custom exceptions
- **Collections Framework**: `ArrayList`, `LinkedList`, `HashSet`, `TreeSet`, `HashMap`, `TreeMap`, `Queue`, `Comparable`, `Comparator`, and iteration patterns
- **Generics & Resources**: Generic classes/methods, bounded types, wildcards (`?`, `? extends`), and `try-with-resources`
- **Memory Management**: Stack vs heap memory, garbage collection basics, and reference lifecycle

### 2. Modern Java (8–21)
- **Functional Programming**: Anonymous classes, lambda expressions, `Predicate`, `Function`, `Consumer`, `Supplier`, and method references
- **Streams API**: Intermediate (`filter`, `map`, `sorted`, `distinct`, `peek`, `limit`, `skip`) and terminal operations (`collect`, `count`, `min`, `max`, `reduce`, `groupingBy`)
- **Date & Time**: `java.time` API (`LocalDate`, `LocalTime`, `LocalDateTime`, formatting)
- **Concurrency**: `Thread`, `Runnable`, `Callable`, `Future`, `ExecutorService`, and `CompletableFuture` (`supplyAsync`, `thenCombine`, `allOf`, `anyOf`, error handling)
- **Modern Collections & APIs**: Mutable vs immutable collections (`List.of()`, `Map.of()`, `Collections.unmodifiableList`)

### 3. Version Control, Build Tools & Debugging
- **Git & GitHub**: `init`, `clone`, `add`, `commit`, `push`, `pull`, `.gitignore`, branching, merging, and conflict resolution
- **Maven & IDE**: Project structure, POM dependencies, breakpoints, step debugging, and call stacks

### 4. SQL & Databases
- **Relational Design**: Tables, primary/foreign keys, relationships, and normalization (1NF–3NF)
- **Queries & Optimization**: CRUD, `WHERE`, `IN`, `BETWEEN`, `LIKE`, joins (`INNER`, `LEFT`, `RIGHT`), `GROUP BY`, `HAVING`, views, indexes, subqueries, and transactions

---

## Practice Folders

| Folder | Topic | Highlights |
|--------|-------|------------|
| [CoreJava](CoreJava/) | Core Java Fundamentals | Casting, control flow, OOP, polymorphism, exceptions, collections, generics, memory, checkpoint |
| [FunctionalInterface_16-11-26](FunctionalInterface_16-11-26/) | Functional Interfaces | Anonymous classes vs lambdas, `Predicate`, `Consumer`, `Function`, `Supplier` |
| [Streams_18-11-26](Streams_18-11-26/) | Java Streams API | Intermediate & terminal operations, E-Commerce order analytics with `Collectors` |
| [date_19-11-26](date_19-11-26/) | Date & Time API | `java.time` date and time exercises |
| [thread_20-11-26](thread_20-11-26/) | Multithreading | Basic thread creation and execution |
| [collable_25-11-26](collable_25-11-26/) | Callable & Future | `ExecutorService`, `Callable`, `Future`, and cancellation |
| [completable_future26-11-26](completable_future26-11-26/) | CompletableFuture Basics | Async task chaining and completion |
| [comfuture_27-11-26](comfuture_27-11-26/) | CompletableFuture Advanced | `allOf`, `anyOf`, timeouts, error handling, and pricing composition |
| [mutableimutable_14-12-26](mutableimutable_14-12-26/) | Collections Mutability | Mutable vs immutable `List`, `Set`, and `Map` |
| [sql_15-11-26](sql_15-11-26/) | MySQL Databases | Food Delivery & Hospital schemas, ER diagrams, and practice queries |

---

## Running the Code

### Java Examples
Navigate into any topic folder, compile, and run the desired class:

```bash
cd CoreJava
javac BasicsAndCasting.java
java BasicsAndCasting
```

### SQL Scripts
Both scripts are written for MySQL. Run them in **MySQL Workbench** or from the command line against a fresh database:

```bat
mysql -u your_username -p < sql_15-11-26/food_delivery_database.sql
mysql -u your_username -p < sql_15-11-26/hospital_database.sql
```

- **Food Delivery**: [food_delivery_database.sql](sql_15-11-26/food_delivery_database.sql) | [ER Diagram](sql_15-11-26/food-delivery-er-diagram.png)
- **Hospital**: [hospital_database.sql](sql_15-11-26/hospital_database.sql) | [ER Diagram](sql_15-11-26/hospital-er-diagram.png)
