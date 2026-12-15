# Java Full-Stack Learning

This repository contains my Java practice programs and notes from learning core Java, modern Java, Git, development tools, and SQL.

## Learning progress

### Core Java

- Java platform basics: JVM, JRE, JDK, JVM architecture, and the compile/run flow.
- Language fundamentals: primitive and reference types, variables, constants, operators, and type casting.
- Control flow: conditionals, `switch`, loops, `break`, and `continue`.
- Object-oriented programming: classes, fields, methods, constructors, `this`, `super`, access modifiers, and packages.
- Inheritance and polymorphism: interfaces, abstract classes, method overloading, and overriding.
- Exceptions: `try`/`catch`/`finally`, `throw` and `throws`, custom exceptions, and checked versus unchecked exceptions.
- Collections and generics: `List`, `Set`, `Map`, `Queue`, iteration, `Comparable`, `Comparator`, bounded types, and wildcards.
- Memory and resource basics: stack and heap, garbage collection, common memory pitfalls, and try-with-resources.

### Modern Java (Java 8–21)

- Functional programming: lambda expressions, functional interfaces (`Predicate`, `Function`, `Consumer`, `Supplier`), and method references.
- Streams: creating streams, intermediate and terminal operations, the `Collectors` API, and parallel-stream considerations.
- `Optional` and the `java.time` API.
- Concurrency: `Callable`, `Future`, and `CompletableFuture` fundamentals and asynchronous use cases.
- Language features: records, sealed classes, text blocks, switch expressions, `var`, and pattern matching.
- Immutable collections and modern APIs such as `List.of()`, `Map.of()`, and newer `String` methods.

### Git and development tools

- Git basics: initialize or clone a repository, stage and commit changes, push and pull, `.gitignore`, and SSH setup.
- Branching and merging, including resolving merge conflicts.
- Maven project structure, the POM, dependencies, lifecycle, and profiles.
- IDE debugging: breakpoints, conditional breakpoints, logpoints, stepping, watch variables, and call stacks.

### SQL and relational databases

- Tables, primary and foreign keys, relationships, and normalization (1NF–3NF).
- CRUD operations and filtering with `WHERE`, `IN`, `BETWEEN`, and `LIKE`.
- Practicing a MySQL food-delivery schema with customers, restaurants, menu items, orders, order items, and payments.
- Joining related tables to inspect order details.

### AI-assisted development

- Using Copilot to help draft code and debug, then reviewing generated code for correctness, clarity, and maintainability.

## Practice examples

The dated folders contain focused exercises, including functional interfaces, streams, `Callable`/`Future`, `CompletableFuture`, and mutable versus immutable collections.

The SQL practice script and ER diagram are in [`sql_15-11-26/`](sql_15-11-26/):

- [food_delivery_database.sql](sql_15-11-26/food_delivery_database.sql)
- [Food delivery ER diagram](sql_15-11-26/food-delivery-er-diagram.png)

The SQL script is written for MySQL and expects a fresh `food_del_db` schema. It creates and selects the database, creates the tables, inserts sample rows, and runs example queries.
