package main;

import objects.*;

public class Main {
    public static void main(String[] args) {
        System.out.println("Hello Java");

        Student studentFranta = new Student();
        studentFranta.setId(1);
        studentFranta.setName("Franta Jetel");
        System.out.println(studentFranta.toString());

        Student studentHonza = new Student(2, "Honza Novák");
        System.out.println(studentHonza.toString());

        Person personVysvetlovatel = new Teacher(1, "Adam Vysvětlovatel");
        System.out.println(personVysvetlovatel.toString());

        Teacher teacherVysvetlovatel = (Teacher) personVysvetlovatel;
        teacherVysvetlovatel.addStudent(studentFranta);
        teacherVysvetlovatel.addStudent(studentHonza);
        teacherVysvetlovatel.writeAllStudents();

        teacherVysvetlovatel.removeStudent(studentHonza);
        teacherVysvetlovatel.writeAllStudents();
    }
}
