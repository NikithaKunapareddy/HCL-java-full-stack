// Inheritance & Polymorphism: abstract class, interface, overloading, overriding

interface Payable {
    void pay(double amount);
}

abstract class PaymentMethod implements Payable {
    String accountHolder;

    PaymentMethod(String accountHolder) {
        this.accountHolder = accountHolder;
    }

    // concrete method in abstract class
    void printReceipt(double amount) {
        System.out.println("Receipt for " + accountHolder + " -> Rs." + amount);
    }
}

class UpiPayment extends PaymentMethod {
    String upiId;

    UpiPayment(String accountHolder, String upiId) {
        super(accountHolder);
        this.upiId = upiId;
    }

    // method overriding
    @Override
    public void pay(double amount) {
        System.out.println("Paid Rs." + amount + " via UPI (" + upiId + ")");
        printReceipt(amount);
    }

    // method overloading
    public void pay(double amount, String note) {
        System.out.println("Note: " + note);
        pay(amount);
    }
}

class CardPayment extends PaymentMethod {
    String cardLast4;

    CardPayment(String accountHolder, String cardLast4) {
        super(accountHolder);
        this.cardLast4 = cardLast4;
    }

    @Override
    public void pay(double amount) {
        System.out.println("Paid Rs." + amount + " via Card ending " + cardLast4);
        printReceipt(amount);
    }
}

public class InheritancePolymorphism {
    public static void main(String[] args) {
        // runtime polymorphism
        Payable p1 = new UpiPayment("Nikita", "nikita@upi");
        Payable p2 = new CardPayment("Kiran", "4821");

        p1.pay(1500);
        System.out.println();
        p2.pay(3200);

        System.out.println();
        UpiPayment upi = new UpiPayment("Ravi", "ravi@upi");
        upi.pay(750, "Dinner split"); // overloaded method
    }
}
