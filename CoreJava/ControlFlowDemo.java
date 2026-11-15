public class ControlFlowDemo {
    public static void main(String[] args) {

        // if-else
        int marks = 82;
        if (marks >= 90) {
            System.out.println("Grade: A+");
        } else if (marks >= 75) {
            System.out.println("Grade: A");
        } else if (marks >= 50) {
            System.out.println("Grade: B");
        } else {
            System.out.println("Grade: Fail");
        }

        // switch
        int day = 3;
        switch (day) {
            case 1:
                System.out.println("Monday");
                break;
            case 2:
                System.out.println("Tuesday");
                break;
            case 3:
                System.out.println("Wednesday");
                break;
            default:
                System.out.println("Other day");
        }

        // while loop
        int count = 1;
        System.out.print("While: ");
        while (count <= 5) {
            System.out.print(count + " ");
            count++;
        }
        System.out.println();

        // for loop with continue and break
        System.out.print("For (skip 3, stop at 7): ");
        for (int i = 1; i <= 10; i++) {
            if (i == 3) {
                continue;
            }
            if (i == 7) {
                break;
            }
            System.out.print(i + " ");
        }
        System.out.println();

        // enhanced for loop
        String[] cities = {"Hyderabad", "Chennai", "Bangalore", "Mumbai"};
        System.out.print("Cities: ");
        for (String city : cities) {
            System.out.print(city + " ");
        }
        System.out.println();
    }
}
