# HCL Java Full-Stack Learning

![Java](https://img.shields.io/badge/Java-8--21-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Git](https://img.shields.io/badge/Git-Version%20Control-F05032?style=for-the-badge&logo=git&logoColor=white)
![Core Java](https://img.shields.io/badge/Core%20Java-OOP%20%26%20Collections-007396?style=for-the-badge)
![Modern Java](https://img.shields.io/badge/Modern%20Java-Lambdas%20%26%20Streams-2EA44F?style=for-the-badge)
![Concurrency](https://img.shields.io/badge/Async-CompletableFuture-6F42C1?style=for-the-badge)
![Repo Size](https://img.shields.io/github/repo-size/NikithaKunapareddy/HCL-java-full-stack?style=for-the-badge&color=0969DA)
![Last Commit](https://img.shields.io/github/last-commit/NikithaKunapareddy/HCL-java-full-stack?style=for-the-badge&color=success)

A complete, hands-on **Java Full-Stack** learning repository documenting daily practice across **Core Java**, **Modern Java (8–21)**, **Concurrency & Async Programming**, **Git**, and **MySQL Databases**. Every module is organized into focused folders with clean, runnable examples.

---

## Table of Contents

- [Syllabus Overview](#syllabus-overview)
- [Repository Structure](#repository-structure)
- [Module-by-Module Breakdown](#module-by-module-breakdown)
- [SQL Database Projects](#sql-database-projects)
- [Getting Started](#getting-started)
- [Tech Stack & Tools](#tech-stack--tools)

---

## Syllabus Overview

| Phase | Topics Covered |
|-------|----------------|
| **1. Core Java Fundamentals** | JVM/JRE/JDK, data types, operators, casting, control flow, OOP (`this`, `super`, access modifiers), interfaces & abstract classes, overloading & overriding, exception handling, Collections (`List`, `Set`, `Map`, `Queue`, `Comparable`, `Comparator`), generics, wildcards, `try-with-resources`, stack vs heap memory, GC |
| **2. Modern Java (8–21)** | Anonymous classes, lambda expressions, `Predicate`, `Function`, `Consumer`, `Supplier`, method references, Streams API (`filter`, `map`, `sorted`, `distinct`, `peek`, `limit`, `skip`, `collect`, `groupingBy`), `java.time` API, `Thread`, `Callable` & `Future`, `CompletableFuture`, mutable vs immutable collections |
| **3. Version Control & Tools** | Git (`init`, `clone`, `add`, `commit`, `push`, `pull`, `.gitignore`, branching, merging, rebasing), Maven, IDE debugging |
| **4. SQL & Databases** | Relational modeling, normalization (1NF–3NF), CRUD, `WHERE`/`IN`/`BETWEEN`/`LIKE`, joins, `GROUP BY`/`HAVING`, views, indexes, constraints, subqueries, transactions |

---

## Repository Structure

```text
HCL-java-full-stack/
├── CoreJava/                     # Core Java fundamentals, OOP, collections, generics, memory
├── FunctionalInterface_16-11-26/ # Anonymous classes, lambdas, built-in functional interfaces
├── Streams_18-11-26/             # Intermediate & terminal stream operations + E-Commerce demo
├── date_19-11-26/                # Java Date & Time API (java.time)
├── thread_20-11-26/              # Multithreading basics
├── collable_25-11-26/            # Callable, Future, ExecutorService, async stages
├── completable_future26-11-26/   # CompletableFuture basics
├── comfuture_27-11-26/           # Advanced CompletableFuture (allOf, anyOf, timeouts, errors)
├── mutableimutable_14-12-26/     # Mutable vs immutable collections
├── sql_15-11-26/                 # MySQL schemas, queries & ER diagrams
├── hello.java                    # Starter Hello World program
├── otp.java                      # Random OTP generator
├── ranname.java                  # Random name picker
├── student.java                  # Basic Student class & constructor practice
├── main.java                     # Scratch/entry file
└── .gitignore                    # Excludes compiled .class and archive files
```

---

## Module-by-Module Breakdown

### 1. Core Java — [`CoreJava/`](CoreJava/)
| File | Concepts |
|------|----------|
| [`BasicsAndCasting.java`](CoreJava/BasicsAndCasting.java) | JVM/JRE/JDK flow, primitives, constants, operators, widening/narrowing casting, arrays |
| [`ControlFlowDemo.java`](CoreJava/ControlFlowDemo.java) | `if`/`else`, `switch`, `while`, `for`, enhanced `for`, `break`, `continue` |
| [`OopConcepts.java`](CoreJava/OopConcepts.java) | Classes, constructors, `this`, `super`, `private`/`protected`/`public` |
| [`InheritancePolymorphism.java`](CoreJava/InheritancePolymorphism.java) | Interfaces, abstract classes, method overloading, overriding, runtime polymorphism |
| [`ExceptionHandlingDemo.java`](CoreJava/ExceptionHandlingDemo.java) | `try-catch-finally`, `throw` vs `throws`, checked/unchecked & custom exceptions |
| [`CollectionsDemo.java`](CoreJava/CollectionsDemo.java) | `ArrayList`, `HashSet`, `TreeSet`, `HashMap`, `TreeMap`, `Queue`, `Comparable`, `Comparator`, `Iterator` |
| [`GenericsAndResources.java`](CoreJava/GenericsAndResources.java) | Generic classes/methods, bounded types, wildcards (`?`, `? extends`), `try-with-resources` |
| [`MemoryManagementDemo.java`](CoreJava/MemoryManagementDemo.java) | Stack vs heap memory, object lifecycle, `System.gc()`, `Runtime` heap stats |
| [`CoreJavaCheckpoint.java`](CoreJava/CoreJavaCheckpoint.java) | Assessment 1: OOP + custom exception + `Map`/`List` + `Comparator` |

### 2. Functional Interfaces — [`FunctionalInterface_16-11-26/`](FunctionalInterface_16-11-26/)
| File | Concepts |
|------|----------|
| [`Questions.java`](FunctionalInterface_16-11-26/Questions.java) | Problem statements for Employee Attendance & Customer Order exercises |
| [`AttendanceAnonymous.java`](FunctionalInterface_16-11-26/AttendanceAnonymous.java) | Attendance filtering using anonymous classes |
| [`AttendanceLambda.java`](FunctionalInterface_16-11-26/AttendanceLambda.java) | Attendance filtering using lambda expressions |
| [`AttendanceFunctional.java`](FunctionalInterface_16-11-26/AttendanceFunctional.java) | `Predicate`, `Consumer`, `Supplier`, `Function`, and custom `@FunctionalInterface` |
| [`Main.java`](FunctionalInterface_16-11-26/Main.java) | Customer Order System combining `Predicate`, `Function`, `Consumer`, `Supplier`, and method reference |

### 3. Streams API — [`Streams_18-11-26/`](Streams_18-11-26/)
| File | Concepts |
|------|----------|
| [`IntermediateOperations.java`](Streams_18-11-26/IntermediateOperations.java) | `filter`, `map`, `sorted`, `distinct`, `peek`, `limit`, `skip` |
| [`TerminalOperations.java`](Streams_18-11-26/TerminalOperations.java) | `forEach`, `count`, `min`, `max`, `sum`, `average`, `collect`, `anyMatch`, `allMatch`, `noneMatch`, `findFirst`, `toArray` |
| [`ECommerceOrders.java`](Streams_18-11-26/ECommerceOrders.java) | Real-world order analytics: filtering, sorting, min/max, sales totals, `Collectors.groupingBy` category & city |

### 4. Date & Time, Multithreading & Async
| Folder | Files | Concepts |
|--------|-------|----------|
| [`date_19-11-26/`](date_19-11-26/) | [`DateBasics.java`](date_19-11-26/DateBasics.java) | `LocalDate`, `LocalTime`, `LocalDateTime`, formatting |
| [`thread_20-11-26/`](thread_20-11-26/) | [`main.java`](thread_20-11-26/main.java) | Creating and running threads |
| [`collable_25-11-26/`](collable_25-11-26/) | [`main.java`](collable_25-11-26/main.java), [`main1.java`](collable_25-11-26/main1.java), [`completable_future.java`](collable_25-11-26/completable_future.java), [`CompletableFutureStages.java`](collable_25-11-26/CompletableFutureStages.java), [`student.java`](collable_25-11-26/student.java) | `Callable`, `Future`, `ExecutorService`, cancellation, and `CompletableFuture` stage chaining |
| [`completable_future26-11-26/`](completable_future26-11-26/) | [`1.java`](completable_future26-11-26/1.java), [`future.java`](completable_future26-11-26/future.java) | `Future` and `CompletableFuture` fundamentals |
| [`comfuture_27-11-26/`](comfuture_27-11-26/) | [`fum.java`](comfuture_27-11-26/fum.java), [`EmployeeExample.java`](comfuture_27-11-26/EmployeeExample.java) | `allOf`, `anyOf`, timeouts, payment error handling, pricing composition |
| [`mutableimutable_14-12-26/`](mutableimutable_14-12-26/) | [`main.java`](mutableimutable_14-12-26/main.java) | Mutable vs immutable collections (`List.of()`, `Map.of()`, unmodifiable wrappers) |

### 5. Standalone Practice Files (Root)
- [`hello.java`](hello.java) — Basic Java syntax & output
- [`otp.java`](otp.java) — OTP generation logic
- [`ranname.java`](ranname.java) — Random name selection
- [`student.java`](student.java) — Student class with parameterized constructor

---

## SQL Database Projects — [`sql_15-11-26/`](sql_15-11-26/)

### 1. Food Delivery Database
- **Script**: [`food_delivery_database.sql`](sql_15-11-26/food_delivery_database.sql)
- **Models**: Customers, restaurants, menu items, orders, order items, and payments with sample data, filters, and multi-table joins.

![Food Delivery ER Diagram](sql_15-11-26/food-delivery-er-diagram.png)

### 2. Hospital Management Database
- **Script**: [`hospital_database.sql`](sql_15-11-26/hospital_database.sql)
- **Models**: Departments, doctors, patients, appointments, medications, and prescriptions with CRUD, joins, aggregations, views, indexes, subqueries, and transactions.

![Hospital ER Diagram](sql_15-11-26/hospital-er-diagram.png)

---

## Getting Started

### Prerequisites
- **JDK 8+** (JDK 17 or 21 recommended)
- **MySQL 8+** (for SQL scripts)
- **Git**

### Clone & Run Java Examples
```bash
git clone https://github.com/NikithaKunapareddy/HCL-java-full-stack.git
cd HCL-java-full-stack/CoreJava
javac BasicsAndCasting.java
java BasicsAndCasting
```

### Run MySQL Scripts
Open a script in **MySQL Workbench** or run from the terminal against a fresh database:
```bat
mysql -u your_username -p < sql_15-11-26/food_delivery_database.sql
mysql -u your_username -p < sql_15-11-26/hospital_database.sql
```

---

## Tech Stack & Tools

- **Language**: Java (Core Java, Java 8+ Lambdas, Streams, `CompletableFuture`)
- **Database**: MySQL
- **Version Control**: Git & GitHub
- **IDE**: VS Code / IntelliJ IDEA
