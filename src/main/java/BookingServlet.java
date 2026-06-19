import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Form se input values fetch karna (Names bilkul book.jsp wale hone chahiye)
        String clientName = request.getParameter("clientName");
        String clientEmail = request.getParameter("clientEmail");
        String clientBudget = request.getParameter("clientBudget");
        String shootType = request.getParameter("shootType");
        
        try {
            // 2. Database connection establish karna
            Class.forName("com.mysql.cj.jdbc.Driver");
            // DHYAN DEIN: "apna_password" ki jagah apna MySQL password likhein
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/samstudio", "root", "apna_password");
            
            // 3. Data ko table mein INSERT karne ki query
            // Nayi booking hai, isliye status by default 'Pending' rahega
            String query = "INSERT INTO bookings (client_name, client_email, budget, shoot_type, status) VALUES (?, ?, ?, ?, 'Pending')";
            PreparedStatement pstmt = con.prepareStatement(query);
            
            pstmt.setString(1, clientName);
            pstmt.setString(2, clientEmail);
            pstmt.setString(3, clientBudget);
            pstmt.setString(4, shootType);
            
            // Query execute karna (Database mein save karna)
            pstmt.executeUpdate();
            con.close();
            
            // 4. Booking successful hone ke baad user ko kahan bhejna hai?
            // Abhi ke liye main wapas home page (index.jsp) par bhej raha hoon.
            response.sendRedirect("index.jsp"); 
            
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Booking Error: " + e.getMessage());
        }
    }
}