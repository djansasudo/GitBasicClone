package objects;

public class Student implements PersonInterface {
    private int id;
    private String name;

    public Student(int id, String name) {
        setId(id);
        setName(name);
    }

    public Student() {

    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    @Override
    public String toString() {
        return getId() + ": " + getName();
    }
}