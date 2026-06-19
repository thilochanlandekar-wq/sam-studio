
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/UpdatePackageServlet")
public class UpdatePackageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Form se aane wala data catch karna
        String packageId = request.getParameter("id");
        String serviceName = request.getParameter("serviceName");
        String imageUrl = request.getParameter("imageUrl");
        String duration = request.getParameter("duration");
        String priceRange = request.getParameter("priceRange");
        
        try {
            // 2. Database connection ("apna_password" change karna na bhoolein)
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/samstudio", "root", "root");
            
            // 3. Update Query
            String query = "UPDATE packages SET service_name=?, image_url=?, duration=?, price_range=? WHERE id=?";
            PreparedStatement pstmt = con.prepareStatement(query);
            
            pstmt.setString(1, serviceName);
            pstmt.setString(2, imageUrl);
            pstmt.setString(3, duration);
            pstmt.setString(4, priceRange);
            pstmt.setString(5, packageId);
            
            // Query execute karna
            pstmt.executeUpdate();
            con.close();
            
            // 4. Update hone ke baad wapas Admin Panel par redirect karna
            // Agar aap packages load karne ke liye kisi specific Servlet ka use kar rahe hain, 
            // toh "admin.jsp" ki jagah uska naam likhein (Jaise "LoadAdminData")
            response.sendRedirect("admin.jsp"); 
            
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Database Error: " + e.getMessage());
        }
    }
}