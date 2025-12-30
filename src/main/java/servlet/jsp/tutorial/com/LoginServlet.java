package servlet.jsp.tutorial.com;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * LoginServlet - Handles user login and authentication
 *
 * This servlet demonstrates:
 * - Processing form submissions
 * - Session attribute management
 * - Request parameter handling
 * - Response redirects with parameters
 * - Creating and storing JavaBean in session
 *
 * URL pattern: /login (configured in web.xml)
 */
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Demo valid credentials (in production, check against database)
    private static final String VALID_GSM = "567";
    private static final String VALID_USERNAME = "admin";
    private static final String VALID_PASSWORD = "admin123";

    /**
     * Handles POST requests from login form
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form parameters
        String gsm = request.getParameter("gsm");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Get or create session
        HttpSession session = request.getSession();

        // Method 1: GSM-based authentication (from transcript demo)
        if (gsm != null && !gsm.isEmpty()) {
            if (VALID_GSM.equals(gsm)) {
                // Create customer object
                Customer customer = new Customer();
                customer.setId(1);
                customer.setName("John");
                customer.setSurname("Doe");
                customer.setEmail("john.doe@example.com");

                // Store in session
                session.setAttribute("customer", customer);
                session.setAttribute("loggedIn", true);

                // Redirect to admin dashboard
                response.sendRedirect("admin/dashboard.jsp");
                return;
            } else {
                // Invalid GSM - redirect with error message
                response.sendRedirect("loginLast.jsp?message=User not found");
                return;
            }
        }

        // Method 2: Username/password authentication
        if (username != null && password != null) {
            if (VALID_USERNAME.equals(username) && VALID_PASSWORD.equals(password)) {
                // Create customer object
                Customer customer = new Customer();
                customer.setId(1);
                customer.setName("Admin");
                customer.setSurname("User");
                customer.setEmail("admin@example.com");

                // Store in session
                session.setAttribute("customer", customer);
                session.setAttribute("loggedIn", true);
                session.setAttribute("username", username);

                // Redirect to admin dashboard
                response.sendRedirect("admin/dashboard.jsp");
                return;
            } else {
                // Invalid credentials - redirect with error
                response.sendRedirect("loginLast.jsp?message=Invalid username or password");
                return;
            }
        }

        // No valid parameters provided
        response.sendRedirect("index.jsp?message=Please provide login credentials");
    }

    /**
     * Handles GET requests - redirects to login form
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.jsp");
    }
}
