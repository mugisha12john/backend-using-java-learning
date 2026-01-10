package servlet;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/xml-servlet")
public class XmlServlet extends HttpServlet {

    @Override
    public void init() throws ServletException {
        System.out.println("XmlServlet init()");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("XmlServlet doGet()");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html><body>");
        out.println("<h2>web.xml Configured Servlet</h2>");
        out.println("<p>This servlet is mapped using web.xml, not annotation.</p>");
        out.println("</body></html>");
    }

    @Override
    public void destroy() {
        System.out.println("XmlServlet destroy()");
    }
}
