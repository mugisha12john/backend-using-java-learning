package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import utils.DBConnection;

@WebServlet("/users")
public class DisplayUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html>");
        out.println("<head>");
        // Import Kumbh Sans from Google Fonts
        out.println("<link href='https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@400;700&display=swap' rel='stylesheet'>");

        // CSS Styling
        out.println("<style>");
        out.println("body { font-family: 'Kumbh Sans', sans-serif; padding: 40px; background-color: #f4f4f4; }");
        out.println("h2 { color: #e67e22; }"); // Orange Heading
        out.println("table { width: 60%; border-collapse: collapse; background-color: white; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }");
        out.println("th { background-color: #e67e22; color: white; padding: 12px; text-align: left; }");
        out.println("td { padding: 10px; border-bottom: 1px solid #ddd; color: #333; }");
        out.println("tr:nth-child(even) { background-color: #fff5eb; }"); // Light orange zebra stripes
        out.println("tr:hover { background-color: #ffe0c1; }"); // Hover effect
        out.println("</style>");

        out.println("</head>");
        out.println("<body>");
        out.println("<h2>Registered Users, Kinini Sacco</h2>");

        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT username, password FROM user";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            out.println("<table>");
            out.println("<thead><tr><th>Username</th><th>Password</th></tr></thead>");
            out.println("<tbody>");

            while (rs.next()) {
                out.println("<tr>");
                out.println("<td>" + rs.getString("username") + "</td>");
                out.println("<td>" + rs.getString("password") + "</td>");
                out.println("</tr>");
            }

            out.println("</tbody></table>");

            rs.close();
            ps.close();
        } catch (SQLException e) {
            e.printStackTrace();
            out.println("<p style='color:red;'>Database error occurred</p>");
        }

        out.println("</body></html>");
    }
}