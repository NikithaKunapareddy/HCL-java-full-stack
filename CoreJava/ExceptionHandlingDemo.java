// Exception Handling: try-catch-finally, throw vs throws, custom exception, checked vs unchecked

// custom checked exception
class InsufficientBalanceException extends Exception {
    InsufficientBalanceException(String message) {
        super(message);
    }
}

public class ExceptionHandlingDemo {

    static double balance = 5000;

    // throws declares checked exception
    static void withdraw(double amount) throws InsufficientBalanceException {
        if (amount <= 0) {
            // unchecked exception using throw
            throw new IllegalArgumentException("Amount must be greater than 0");
        }
        if (amount > balance) {
            throw new InsufficientBalanceException("Not enough balance! Available: " + balance);
        }
        balance -= amount;
        System.out.println("Withdrawn: " + amount + ", Remaining: " + balance);
    }

    public static void main(String[] args) {

        // 1. unchecked exception (ArithmeticException)
        try {
            int result = 10 / 0;
            System.out.println(result);
        } catch (ArithmeticException e) {
            System.out.println("Caught unchecked exception: " + e.getMessage());
        } finally {
            System.out.println("Finally block always runs");
        }

        System.out.println();

        // 2. custom checked exception
        try {
            withdraw(2000);
            withdraw(4000); // this will fail
        } catch (InsufficientBalanceException e) {
            System.out.println("Transaction failed: " + e.getMessage());
        } catch (IllegalArgumentException e) {
            System.out.println("Invalid input: " + e.getMessage());
        }
    }
}
