package controlStatements;

public class ControlStatements {

    public void ifStatement() {
        int age = 20;
        if (age > 18) {
            System.out.print("Age is greater than 18");
        }

        int number = 13;
        if (number % 2 == 0) {
            System.out.println("even number");
        } else {
            System.out.println("odd number");
        }

        int marks = 65;

        if (marks < 50) {
            System.out.println("fail");
        } else if (marks >= 50 && marks < 60) {
            System.out.println("D grade");
        } else if (marks >= 60 && marks < 70) {
            System.out.println("C grade");
        } else if (marks >= 70 && marks < 80) {
            System.out.println("B grade");
        } else if (marks >= 80 && marks < 90) {
            System.out.println("A grade");
        } else if (marks >= 90 && marks < 100) {
            System.out.println("A+ grade");
        } else {
            System.out.println("Invalid!");
        }
    }

    public void switchStatement() {
        int number = 20;
        switch (number) {
            case 10:
                System.out.println("10");
                break;
            case 20:
                System.out.println("20");
                break;
            case 30:
                System.out.println("30");
                break;
            default:
                System.out.println("Not in 10, 20 or 30");
        }

        int number2 = 20;
        switch (number2) {
            case 10:
                System.out.println("10");
            case 20:
                System.out.println("20");
            case 30:
                System.out.println("30");
            default:
                System.out.println("Not in 10, 20 or 30");
        }
    }

    public void forLoop() {
        for (int i = 1; i <= 10; i++) {
            System.out.println(i);
        }

        int arr[] = {12, 23, 44, 56, 78};
        for (int i : arr) {
            System.out.println(i);
        }

        aa:
        for (int i = 1; i <= 3; i++) {
            bb:
            for (int j = 1; j <= 3; j++) {
                if (i == 2 && j == 2) {
                    break aa;
                }
                System.out.println(i + " " + j);
            }
        }

        aa:
        for (int i = 1; i <= 3; i++) {
            bb:
            for (int j = 1; j <= 3; j++) {
                if (i == 2 && j == 2) {
                    break bb;
                }
                System.out.println(i + " " + j);
            }
        }

        for (int i = 1; i <= 10; i++) {
            if (i == 5) {
                break;  // break loop
            }
            System.out.println(i);
        }

        for (int i = 1; i <= 3; i++) {
            for (int j = 1; j <= 3; j++) {
                if (i == 2 && j == 2) {
                    break; //break inner loop
                }
                System.out.println(i + " " + j);
            }
        }

        for (int i = 1; i <= 10; i++) {
            if (i == 5) {
                continue; //continue with next i
            }
            System.out.println(i);
        }
    }

    public void whileLoop() {
        int i = 1;
        while (i <= 10) {
            System.out.println(i);
            i++;
        }

        while (true) {
            System.out.println("infinitive while loop");
        }
    }

    public void doWhileLoop() {
        int i = 1;
        do {
            System.out.println(i);
            i++;
        } while (i <= 10);

        do {
            System.out.println("infinitive do while loop");
        } while (true);
    }
}
