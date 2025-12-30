<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%--
    uploadFiles.jsp - File Upload Form

    Demonstrates:
    - HTML form with enctype="multipart/form-data"
    - Multiple file upload support
    - Form submission to servlet
--%>
<%
    session.setAttribute("pageTitle", "File Upload");
%>
<%@ include file="/fragments/header.jspf" %>

<h2>File Upload Demo</h2>

<div class="card">
    <div class="card-title">Upload Files</div>

    <p>Select one or more files to upload. Maximum file size: <strong>5 MB</strong> per file.</p>

    <form action="uploadFiles" method="post" enctype="multipart/form-data">
        <div class="form-group">
            <label for="file">Select File(s):</label>
            <input type="file"
                   id="file"
                   name="file"
                   multiple
                   style="padding: 10px; border: 2px dashed #667eea; border-radius: 4px; width: 100%; max-width: 400px;">
        </div>

        <p><small>Supported: Any file type up to 5MB</small></p>

        <button type="submit" class="btn">Upload</button>
    </form>
</div>

<div class="card">
    <div class="card-title">How It Works</div>

    <h4>HTML Form Requirements:</h4>
    <ul>
        <li><code>method="post"</code> - File uploads require POST method</li>
        <li><code>enctype="multipart/form-data"</code> - Required for file uploads</li>
        <li><code>name="file"</code> - The input must have a name attribute</li>
        <li><code>multiple</code> - Allows selecting multiple files (optional)</li>
    </ul>

    <h4>Servlet Configuration:</h4>
    <pre style="background: #f4f4f4; padding: 15px; border-radius: 4px; overflow-x: auto;">
@WebServlet("/uploadFiles")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,    // 1 MB
    maxFileSize = 1024 * 1024 * 10,     // 10 MB
    maxRequestSize = 1024 * 1024 * 50   // 50 MB
)
public class UploadFilesServlet extends HttpServlet {
    // ...
}</pre>

    <h4>Processing Files:</h4>
    <pre style="background: #f4f4f4; padding: 15px; border-radius: 4px; overflow-x: auto;">
Collection&lt;Part&gt; parts = request.getParts();

for (Part part : parts) {
    String fileName = part.getSubmittedFileName();
    long fileSize = part.getSize();

    // Validate size
    if (fileSize > MAX_FILE_SIZE) {
        // Handle error
        continue;
    }

    // Save file
    try (InputStream is = part.getInputStream();
         FileOutputStream fos = new FileOutputStream(file)) {
        byte[] buffer = new byte[1024];
        int bytesRead;
        while ((bytesRead = is.read(buffer)) != -1) {
            fos.write(buffer, 0, bytesRead);
        }
    }
}</pre>
</div>

<div class="card">
    <div class="card-title">Upload Limits</div>
    <table>
        <tr>
            <th>Limit</th>
            <th>Value</th>
        </tr>
        <tr>
            <td>Maximum file size (enforced)</td>
            <td>5 MB</td>
        </tr>
        <tr>
            <td>Maximum file size (allowed by config)</td>
            <td>10 MB</td>
        </tr>
        <tr>
            <td>Maximum request size</td>
            <td>50 MB</td>
        </tr>
        <tr>
            <td>File size threshold (before disk)</td>
            <td>1 MB</td>
        </tr>
        <tr>
            <td>Upload location</td>
            <td>D:/uploads</td>
        </tr>
    </table>
</div>

<p><a href="index.jsp">&larr; Back to Home</a></p>

<%@ include file="/fragments/footer.jspf" %>
