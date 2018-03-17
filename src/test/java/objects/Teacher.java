package objects;

import java.util.ArrayList;

public class Teacher implements Person {

    private String name;
    private String id;

    private ArrayList<Student> students = new ArrayList();

    public Teacher(int id, String name) {
        setId(id);
        setName(name);
    }

    public String getName() {
        return name;
    }

    public void addStudent(Student student) {
        for (Student s : students) {
            if (s.getId() == student.getId()) {
                System.out.println("Cannot add student already exist in list");
                return;
            }
        }
        students.add(student);
    }

    public void removeStudent(Student student) {
        int toRemove = -1;
        for (int i = 0; i < students.size(); i++) { //find student position in list
            if (students.get(i).getId() == student.getId()) {
                toRemove = i;
                break;
            }
        }
        if (toRemove != -1) {
            students.remove(toRemove);
            System.out.println("Student was removed.");
        }
    }

    public void writeAllStudents() {
        System.out.println("== All students: ==");
        for (Student s : students) {
            System.out.println(s.toString());
        }
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getId() {
        return 0;
    }

    public void setId(int id) {

    }
}
