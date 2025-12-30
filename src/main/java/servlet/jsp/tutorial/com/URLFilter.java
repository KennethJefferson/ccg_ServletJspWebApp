package servlet.jsp.tutorial.com;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * URLFilter - URL filtering and modification
 *
 * This filter demonstrates:
 * - Intercepting requests before they reach servlets/JSPs
 * - URL manipulation (removing .jsp extension)
 * - Logging request URIs
 * - Redirecting to modified URLs
 *
 * Configured in web.xml to filter /admin/* URLs
 */
public class URLFilter implements Filter {

    private FilterConfig filterConfig;

    /**
     * Filter initialization
     */
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        this.filterConfig = filterConfig;
        System.out.println("URLFilter initialized");
    }

    /**
     * Main filter method - processes each request
     */
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        // Get the request URI
        String uri = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();

        // Log the request URI
        System.out.println("URLFilter - URI: " + uri);

        // Check if URL ends with .jsp
        int lastIndex = uri.lastIndexOf(".jsp");

        if (lastIndex > 0) {
            // Remove .jsp extension and redirect
            String newUri = uri.substring(0, lastIndex);

            System.out.println("URLFilter - Redirecting to: " + newUri);

            // Redirect to the clean URL (without .jsp)
            httpResponse.sendRedirect(newUri);
            return;
        }

        // Continue the filter chain
        chain.doFilter(request, response);
    }

    /**
     * Filter destruction
     */
    @Override
    public void destroy() {
        System.out.println("URLFilter destroyed");
        this.filterConfig = null;
    }
}
