
import java.sql.*; // Used for JDBC classes (Connection, Statement, ResultSet, etc.) 
import java.util.Scanner; // Used to take input from user 
 
// Main class 
public class StudentCRUD { 
 
    // Database connection details 
    // URL format: jdbc:mysql://hostname:port/databaseName 
    static final String URL = "jdbc:mysql://localhost:3306/studentdb"; 
 
    // MySQL username 
    static final String USER = "root"; 
 
    // MySQL password 
    static final String PASSWORD = "YOUR PASSWORD"; 
 
    // Main method – Program execution starts here 
    public static void main(String[] args) { 
 
        // Scanner object is used to read user input from keyboard 
        Scanner sc = new Scanner(System.in); 
 
        try { 
 
            // Step 1: Establish connection with database 
            // DriverManager manages database drivers 
            Connection con = DriverManager.getConnection(URL, USER, PASSWORD); 
 
            System.out.println("Connected Successfully!"); 
 
            // Infinite loop to keep menu running until user exits 
            while (true) { 
 
                // Displaying menu options 
                System.out.println("\n===== STUDENT CRUD MENU ====="); 
                System.out.println("1. Insert"); 
                System.out.println("2. View All"); 
                System.out.println("3. Update Marks"); 
                System.out.println("4. Delete"); 
                System.out.println("5. Exit"); 
 
                System.out.print("Choose option: "); 
 
                // Taking user choice 
                int choice = sc.nextInt(); 
 
                // This clears the buffer after nextInt() 
                sc.nextLine(); 
 
                // Statement object is used to execute SQL queries 
                Statement stmt = con.createStatement(); 
 
                // Switch case handles different user choices 
                switch (choice) { 
 
                    // ======================== 
                    // CASE 1: INSERT RECORD 
                    // ======================== 
                    case 1: 
 
                        // Taking input from user 
                        System.out.print("Enter Name: "); 
                        String name = sc.nextLine(); 
 
                        System.out.print("Enter Email: "); 
                        String email = sc.nextLine(); 
 
                        System.out.print("Enter Marks: "); 
                        int marks = sc.nextInt(); 
 
                        // SQL INSERT query 
                        String insertQuery = "INSERT INTO students(name,email,marks) VALUES('" 
                                + name + "','" + email + "'," + marks + ")"; 
 
                        // executeUpdate() is used for INSERT, UPDATE, DELETE 
                        stmt.executeUpdate(insertQuery); 
 
                        System.out.println("Record Inserted!"); 
                        break; 
 
                    // ======================== 
                    // CASE 2: VIEW RECORDS 
                    // ======================== 
                    case 2: 
 
 
                        // SELECT query returns data 
                        ResultSet rs = stmt.executeQuery("SELECT * FROM students"); 
 
                        // Loop through all rows 
                        while (rs.next()) { 
 
                            // rs.getInt / rs.getString fetch data column-wise 
                            System.out.println( 
                                    rs.getInt("id") + " | " + 
                                            rs.getString("name") + " | " + 
                                            rs.getString("email") + " | " + 
                                            rs.getInt("marks")); 
                        } 
                        break; 
 
                    // ======================== 
                    // CASE 3: UPDATE RECORD 
                    // ======================== 
                    case 3: 
 
                        System.out.print("Enter Student ID to Update: "); 
                        int updateId = sc.nextInt(); 
 
                        System.out.print("Enter New Marks: "); 
                        int newMarks = sc.nextInt(); 
 
                        // UPDATE query 
                        stmt.executeUpdate( 
                                "UPDATE students SET marks=" + newMarks + 
                                        " WHERE id=" + updateId); 
 
                        System.out.println("Record Updated!"); 
                        break; 
 
                    // ======================== 
                    // CASE 4: DELETE RECORD 
                    // ======================== 
                    case 4: 
 
                        System.out.print("Enter Student ID to Delete: "); 
                        int deleteId = sc.nextInt(); 
 
                        // DELETE query 
                        stmt.executeUpdate( 
 
                                "DELETE FROM students WHERE id=" + deleteId); 
 
                        System.out.println("Record Deleted!"); 
                        break; 
 
                    // ======================== 
                    // CASE 5: EXIT PROGRAM 
                    // ======================== 
                    case 5: 
 
                        System.out.println("Exiting..."); 
 
                        // Closing database connection 
                        con.close(); 
 
                        // Closing scanner 
                        sc.close(); 
 
                        // Stop program execution 
                        System.exit(0); 
 
                        // If user enters wrong number 
                    default: 
                        System.out.println("Invalid Choice!"); 
                } 
            } 
 
        } catch (Exception e) { 
 
            // If any error occurs, it will be printed here 
            System.out.println("Error: " + e); 
        } 
    } 
} 
 
