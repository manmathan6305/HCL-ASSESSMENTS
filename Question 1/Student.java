import java.util.List;

public class Student {

    private final int studentId;
    private final String studentName;
    private final String department;
    private final int semester;
    private final double subject1Marks;
    private final double subject2Marks;
    private final double subject3Marks;

    public Student(
            int studentId,
            String studentName,
            String department,
            int semester,
            double subject1Marks,
            double subject2Marks,
            double subject3Marks) {
        if (subject1Marks < 0 || subject1Marks > 100
                || subject2Marks < 0 || subject2Marks > 100
                || subject3Marks < 0 || subject3Marks > 100) {
            throw new IllegalArgumentException("Marks must be between 0 and 100.");
        }
        this.studentId = studentId;
        this.studentName = studentName;
        this.department = department;
        this.semester = semester;
        this.subject1Marks = subject1Marks;
        this.subject2Marks = subject2Marks;
        this.subject3Marks = subject3Marks;
    }

    public int getStudentId() {
        return studentId;
    }

    public String getStudentName() {
        return studentName;
    }

    public String getDepartment() {
        return department;
    }

    public int getSemester() {
        return semester;
    }

    public double getSubject1Marks() {
        return subject1Marks;
    }

    public double getSubject2Marks() {
        return subject2Marks;
    }

    public double getSubject3Marks() {
        return subject3Marks;
    }

    public List<Double> getMarksList() {
        return List.of(subject1Marks, subject2Marks, subject3Marks);
    }

    public double getTotalMarks() {
        return subject1Marks + subject2Marks + subject3Marks;
    }

    public double getAverageMarks() {
        return getTotalMarks() / 3.0;
    }

    public double getPercentage() {
        return (getTotalMarks() / 300.0) * 100.0;
    }

    @Override
    public String toString() {
        return String.format(
                "ID: %-3d | Name: %-16s | Dept: %-22s | Sem: %d | Marks: [%.1f, %.1f, %.1f] | Total: %5.1f | Avg: %5.2f | %.2f%%",
                studentId, studentName, department, semester,
                subject1Marks, subject2Marks, subject3Marks,
                getTotalMarks(), getAverageMarks(), getPercentage());
    }
}
