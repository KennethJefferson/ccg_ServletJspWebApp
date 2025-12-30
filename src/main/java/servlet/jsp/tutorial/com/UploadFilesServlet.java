package servlet.jsp.tutorial.com;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.util.Collection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

/**
 * UploadFilesServlet - Handles file uploads with size validation
 *
 * Features:
 * - Multi-file upload support
 * - 5MB maximum file size limit
 * - Buffer-based file writing (1KB buffer)
 * - Error handling for oversized files
 *
 * Configured with @MultipartConfig annotation for file upload support
 * URL pattern: /uploadFiles
 */
@WebServlet("/uploadFiles")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,    // 1 MB - files larger than this are written to disk
    maxFileSize = 1024 * 1024 * 10,     // 10 MB - maximum size per file
    maxRequestSize = 1024 * 1024 * 50   // 50 MB - maximum size of entire request
)
public class UploadFilesServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Maximum allowed file size: 5 MB
    private static final long MAX_FILE_SIZE = 5 * 1024 * 1024;

    // Upload directory - change this to your preferred location
    private static final String UPLOAD_DIR = "D:/uploads";

    @Override
    public void init() throws ServletException {
        super.init();
        // Create upload directory if it doesn't exist
        File uploadDir = new File(UPLOAD_DIR);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
            System.out.println("Created upload directory: " + UPLOAD_DIR);
        }
    }

    /**
     * Handles POST requests for file uploads
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        // Get all uploaded parts
        Collection<Part> parts = request.getParts();

        boolean fileSizeError = false;
        int uploadedCount = 0;
        int skippedCount = 0;

        // Start HTML response
        out.println("<!DOCTYPE html>");
        out.println("<html><head><title>Upload Results</title>");
        out.println("<style>");
        out.println("body { font-family: Arial, sans-serif; margin: 40px; }");
        out.println(".success { color: green; }");
        out.println(".error { color: red; }");
        out.println(".info { color: blue; }");
        out.println("ul { list-style-type: none; padding: 0; }");
        out.println("li { margin: 5px 0; padding: 5px; background: #f0f0f0; }");
        out.println("</style></head><body>");
        out.println("<h1>File Upload Results</h1>");
        out.println("<ul>");

        // Process each part
        for (Part part : parts) {
            String fileName = part.getSubmittedFileName();

            // Skip parts that are not files (e.g., form fields)
            if (fileName == null || fileName.isEmpty()) {
                continue;
            }

            long fileSize = part.getSize();

            // Check file size
            if (fileSize > MAX_FILE_SIZE) {
                out.println("<li class='error'>&#10008; " + fileName +
                        " (" + formatFileSize(fileSize) + ") - Exceeds 5MB limit</li>");
                fileSizeError = true;
                skippedCount++;
                continue;
            }

            // Save the file
            try {
                saveFile(part, fileName);
                out.println("<li class='success'>&#10004; " + fileName +
                        " (" + formatFileSize(fileSize) + ") - Uploaded successfully</li>");
                uploadedCount++;
            } catch (Exception e) {
                out.println("<li class='error'>&#10008; " + fileName +
                        " - Error: " + e.getMessage() + "</li>");
                skippedCount++;
            }
        }

        out.println("</ul>");

        // Summary
        out.println("<h2>Summary</h2>");
        out.println("<p class='info'>Files uploaded: " + uploadedCount + "</p>");

        if (skippedCount > 0) {
            out.println("<p class='error'>Files skipped: " + skippedCount + "</p>");
        }

        if (fileSizeError) {
            out.println("<p class='error'><strong>Note:</strong> Some files were skipped because they exceed the 5MB limit.</p>");
        }

        // Back link
        out.println("<br><a href='uploadFiles.jsp'>Upload More Files</a>");
        out.println(" | <a href='index.jsp'>Back to Home</a>");

        out.println("</body></html>");
        out.flush();
    }

    /**
     * Saves a file part to the upload directory
     *
     * @param part The file part to save
     * @param fileName The name of the file
     * @throws IOException If an I/O error occurs
     */
    private void saveFile(Part part, String fileName) throws IOException {
        // Create the destination file
        File file = new File(UPLOAD_DIR, fileName);

        // Handle duplicate file names
        if (file.exists()) {
            String baseName = fileName;
            String extension = "";
            int dotIndex = fileName.lastIndexOf('.');
            if (dotIndex > 0) {
                baseName = fileName.substring(0, dotIndex);
                extension = fileName.substring(dotIndex);
            }

            int counter = 1;
            while (file.exists()) {
                file = new File(UPLOAD_DIR, baseName + "_" + counter + extension);
                counter++;
            }
        }

        // Write file using buffered approach
        try (InputStream inputStream = part.getInputStream();
             FileOutputStream outputStream = new FileOutputStream(file)) {

            byte[] buffer = new byte[1024]; // 1KB buffer
            int bytesRead;

            while ((bytesRead = inputStream.read(buffer)) != -1) {
                outputStream.write(buffer, 0, bytesRead);
            }
        }

        System.out.println("File saved: " + file.getAbsolutePath());
    }

    /**
     * Formats file size for display
     *
     * @param size File size in bytes
     * @return Formatted string (e.g., "1.5 MB")
     */
    private String formatFileSize(long size) {
        if (size < 1024) {
            return size + " B";
        } else if (size < 1024 * 1024) {
            return String.format("%.1f KB", size / 1024.0);
        } else {
            return String.format("%.1f MB", size / (1024.0 * 1024.0));
        }
    }

    /**
     * Handles GET requests - redirects to upload form
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("uploadFiles.jsp");
    }
}
