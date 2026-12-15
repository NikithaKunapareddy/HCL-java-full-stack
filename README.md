# Java Full-Stack Learning

A growing collection of hands-on exercises in Java, development tools, Git, and SQL. The dated folders keep each topic's examples together.

## What I'm learning

### Core Java

- JVM, JRE, JDK, and how Java code is compiled and run
- Types, variables, operators, casting, conditionals, and loops
- Classes, constructors, encapsulation, inheritance, interfaces, and polymorphism
- Exceptions, custom exceptions, and try-with-resources
- Collections, generics, iteration, `Comparable`, and `Comparator`
- Stack and heap memory, garbage collection, and common memory pitfalls

### Modern Java

- Lambdas, functional interfaces, and method references
- Streams, intermediate and terminal operations, and collectors
- `Optional` and the `java.time` API
- `Callable`, `Future`, and `CompletableFuture`
- Records, sealed classes, text blocks, switch expressions, `var`, and pattern matching
- Immutable collections such as `List.of()` and `Map.of()`

### Tools and workflow

- Git commits, branches, merges, conflict resolution, `.gitignore`, and GitHub
- Maven project structure, dependencies, lifecycle, and profiles
- IDE debugging with breakpoints, watches, stepping, and call stacks
- Using Copilot to explore or draft code, then checking the result for correctness and clarity

### SQL and databases

- Relational tables, primary and foreign keys, relationships, and normalization
- CRUD operations and filtering with `WHERE`, `IN`, `BETWEEN`, and `LIKE`
- Joins, aggregate functions, `GROUP BY`, and `HAVING`
- Constraints, views, indexes, subqueries, and transactions

## Practice folders

- [FunctionalInterface_16-11-26](FunctionalInterface_16-11-26/): functional interfaces and attendance examples
- [Streams_18-11-26](Streams_18-11-26/): stream operations and order examples
- [date_19-11-26](date_19-11-26/): Java date and time practice
- [thread_20-11-26](thread_20-11-26/): thread examples
- [collable_25-11-26](collable_25-11-26/): callable and future exercises
- [completable_future26-11-26](completable_future26-11-26/): `Future` and `CompletableFuture` examples
- [comfuture_27-11-26](comfuture_27-11-26/): `CompletableFuture` examples
- [mutableimutable_14-12-26](mutableimutable_14-12-26/): mutable and immutable collection examples
- [sql_15-11-26](sql_15-11-26/): MySQL scripts and database diagrams

## SQL practice

### Food delivery

The [food delivery script](sql_15-11-26/food_delivery_database.sql) creates a database for customers, restaurants, menu items, orders, order items, and payments. It includes sample data, filtering examples, and a query joining customer orders to their items.

[Food delivery ER diagram](sql_15-11-26/food-delivery-er-diagram.png)

### Hospital

The [hospital script](sql_15-11-26/hospital_database.sql) models departments, doctors, patients, appointments, medications, and prescriptions. It includes sample data and practice queries for CRUD, filters, joins, aggregates, views, indexes, subqueries, and transaction concepts.

[Hospital ER diagram](sql_15-11-26/hospital-er-diagram.png)

## Running the SQL scripts

Both scripts are written for MySQL. Open and run one script at a time in MySQL Workbench. Alternatively, from Windows Command Prompt in the repository folder:

```bat
mysql -u your_username -p < sql_15-11-26/food_delivery_database.sql
mysql -u your_username -p < sql_15-11-26/hospital_database.sql
```

Run these commands from the repository folder and replace `your_username` with your MySQL user. Each script creates and selects its own database and adds example tables and rows. Run a script once against a fresh database; it does not drop existing tables or clear existing data.
