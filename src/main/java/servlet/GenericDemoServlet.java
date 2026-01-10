package servlet;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.GenericServlet;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/generic-demo")
public class GenericDemoServlet extends GenericServlet {

    @Override
    public void init() throws ServletException {
        System.out.println("GenericDemoServlet init()");
    }

    @Override
    public void service(ServletRequest request, ServletResponse response)
            throws ServletException, IOException {

        System.out.println("GenericDemoServlet service()");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html><body>");
        out.println("<h2>GenericServlet Example</h2>");
        out.println("<p>This servlet extends GenericServlet.</p>");
        out.println("</body></html>");
    }

    @Override
    public void destroy() {
        System.out.println("GenericDemoServlet destroy()");
    }
}
