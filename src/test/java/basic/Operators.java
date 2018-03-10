package basic;

public class Operators {

    public void unaryOperator() {
        int x = 10;
        System.out.println(x++);//10 (11)
        System.out.println(++x);//12
        System.out.println(x--);//12 (11)
        System.out.println(--x);//10

        int a = 10;
        int b = 10;
        System.out.println(a++ + ++a);//10+12=22
        System.out.println(b++ + b++);//10+11=21

        int a2 = 10;
        int b2 = -10;
        boolean c = true;
        boolean d = false;
        System.out.println(~a2);//-11 (minus of total positive value which starts from 0)
        System.out.println(~b2);//9 (positive of total minus, positive starts from 0)
        System.out.println(!c);//false (opposite of boolean value)
        System.out.println(!d);//true
    }

    public void arithmeticsOperator() {
        int a = 10;
        int b = 5;
        System.out.println(a + b);//15
        System.out.println(a - b);//5
        System.out.println(a * b);//50
        System.out.println(a / b);//2
        System.out.println(a % b);//0

        System.out.println(10 * 10 / 5 + 3 - 1 * 4 / 2);

        System.out.println(10 << 2);//10*2^2=10*4=40
        System.out.println(10 << 3);//10*2^3=10*8=80
        System.out.println(20 << 2);//20*2^2=20*4=80
        System.out.println(15 << 4);//15*2^4=15*16=240
    }

    public void LogicalOperator() {
        int a = 10;
        int b = 5;
        int c = 20;
        System.out.println(a < b && a < c);//false && true = false
        System.out.println(a < b & a < c);//false & true = false

        int a2 = 10;
        int b2 = 5;
        int c2 = 20;
        System.out.println(a2 < b2 && a2++ < c2);//false && true = false
        System.out.println(a2);//10 because second condition is not checked
        System.out.println(a2 < b2 & a2++ < c2);//false && true = false
        System.out.println(a2);//11 because second condition is checked

        int a3 = 10;
        int b3 = 5;
        int c3 = 20;
        System.out.println(a3 > b3 || a3 < c3);//true || true = true
        System.out.println(a3 > b3 | a3 < c3);//true | true = true
        //|| vs |
        System.out.println(a3 > b3 || a3++ < c3);//true || true = true
        System.out.println(a3);//10 because second condition is not checked
        System.out.println(a3 > b3 | a3++ < c3);//true | true = true
        System.out.println(a3);//11 because second condition is checked
    }

    public void ternaryOperator() {
        int a = 2;
        int b = 5;
        int min = (a < b) ? a : b;
        System.out.println(min);

        int a2 = 10;
        int b2 = 5;
        int min2 = (a2 < b2) ? a2 : b2;
        System.out.println(min2);
    }

    public void assignmentOperator() {
        int a = 10;
        int b = 20;
        a += 4;//a=a+4 (a=10+4)
        b -= 4;//b=b-4 (b=20-4)
        System.out.println(a);
        System.out.println(b);

        int a2 = 10;
        a2 += 3;//10+3
        System.out.println(a2);
        a2 -= 4;//13-4
        System.out.println(a2);
        a2 *= 2;//9*2
        System.out.println(a2);
        a2 /= 2;//18/2
        System.out.println(a2);
    }
}
