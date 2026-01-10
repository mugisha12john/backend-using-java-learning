package servlet;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.Servlet;
import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/interface-demo")
public class InterfaceDemoServlet implements Servlet {

    private ServletConfig config;

    @Override
    public void init(ServletConfig config) throws ServletException {
        this.config = config;
        System.out.println("InterfaceDemoServlet init()");
    }

    @Override
    public void service(ServletRequest request, ServletResponse response)
            throws ServletException, IOException {

        System.out.println("InterfaceDemoServlet service()");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html><body>");
        out.println("<h2>Servlet Interface Example</h2>");
        out.println("<p>This servlet implements the Servlet interface.</p>");
        out.println("</body></html>");
    }

    @Override
    public void destroy() {
        System.out.println("InterfaceDemoServlet destroy()");
    }

    @Override
    public ServletConfig getServletConfig() {
        return config;
    }

    @Override
    public String getServletInfo() {
        return "InterfaceDemoServlet - Demonstrates Servlet Interface";
    }
}
