package basic;

public class DataTypes {

    int data = 50;//instance variable
    static int m = 100;//static variable

    public void writeNumber() {
        int n = 90;//local variable

        int a1 = 10;
        int b1 = 10;
        int c1 = a1 + b1;
        System.out.println(c1);

        int myInteger = 10;
        float floatFromInteger = myInteger;
        System.out.println(myInteger);
        System.out.println(floatFromInteger);

        float myFloat = 10.5f;
        //int a=f;//Compile time error
        int integerFromFloat = (int) myFloat;
        System.out.println(myFloat);
        System.out.println(integerFromFloat);

        int a2 = 130;
        byte byteFromInteger = (byte) a2;
        System.out.println(a2);
        System.out.println(byteFromInteger);

        byte a = 10;
        byte b = 10;
        //byte c=a+b;//Compile Time Error: because a+b=20 will be int
        byte c = (byte) (a + b);
        System.out.println(c);
    }

}
