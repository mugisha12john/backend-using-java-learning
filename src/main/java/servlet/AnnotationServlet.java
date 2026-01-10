package servlet;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/annotation")
public class AnnotationServlet extends HttpServlet {

    @Override
    public void init() throws ServletException {
        System.out.println("AnnotationServlet init()");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("AnnotationServlet doGet()");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html><body>");
        out.println("<h2>Annotation Servlet Example</h2>");
        out.println("<p>This servlet is mapped using @WebServlet annotation.</p>");
        out.println("</body></html>");
    }

    @Override
    public void destroy() {
        System.out.println("AnnotationServlet destroy()");
    }
}
