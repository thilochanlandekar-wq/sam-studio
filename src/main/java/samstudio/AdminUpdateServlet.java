package samstudio; 

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AdminUpdateServlet")
public class AdminUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. admin.jsp form se data lena
        String bookingId = request.getParameter("bookingId");
        String revisedBudget = request.getParameter("revisedBudget");
        String notes = request.getParameter("notes");
        String action = request.getParameter("action"); 
        
        try {
            // 2. Database connection
            // DHYAN DEIN: "apna_password" ki jagah apna actual MySQL password likhein
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/samstudio", "root", "root");
            
            // 3. Database mein Update Query chalana
            String query = "UPDATE bookings SET revised_budget=?, notes=?, status=? WHERE id=?";
            PreparedStatement pstmt = con.prepareStatement(query);
            
            pstmt.setString(1, revisedBudget);
            pstmt.setString(2, notes);
            
            if("accept".equals(action)){
                pstmt.setString(3, "Accepted");
            } else {
                pstmt.setString(3, "Pending"); 
            }
            
            pstmt.setString(4, bookingId);
            
            pstmt.executeUpdate();
            con.close();
            
            // 4. Sabse zaroori line: Update hone ke baad wapas admin.jsp par bhej dena
            response.sendRedirect("admin.jsp");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Sucessfull: " + e.getMessage());
        }
    }
}