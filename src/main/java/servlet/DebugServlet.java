package servlet;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/debug")
public class DebugServlet extends HttpServlet {

    @Override
    public void init() throws ServletException {
        System.out.println("DebugServlet init()");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("DebugServlet doGet()");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html><body>");
        out.println("<h2>Debug & Exception Handling Demo</h2>");

        try {
            // Deliberate error: dividing by zero
            int result = 10 / 0;
            out.println("<p>Result: " + result + "</p>");
        } catch (ArithmeticException e) {
            e.printStackTrace(); // Console log
            out.println("<p style='color:red;'>Error occurred: " + e.getMessage() + "</p>");
        }

        out.println("<p>Servlet continues running after exception.</p>");
        out.println("</body></html>");
    }

    @Override
    public void destroy() {
        System.out.println("DebugServlet destroy()");
    }
}
