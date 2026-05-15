<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Student – HMS</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<%@ include file="header.jsp" %>

<main>
    <div class="page-header">
        <div>
            <h2>Delete Student Record</h2>
            <p class="subtitle">Permanently remove a student from the hostel database</p>
            <div class="gold-line"></div>
        </div>
    </div>

    <%-- Flash Message --%>
    <%
        String flash = (String) session.getAttribute("flashMsg");
        if (flash != null) {
            session.removeAttribute("flashMsg");
            String[] parts = flash.split("\\|", 2);
            String type = parts[0]; String msg = parts[1];
            String cls = "success".equals(type) ? "alert-success" : "alert-error";
            String icon = "success".equals(type) ? "&#10004;" : "&#9888;";
    %>
        <div class="alert <%= cls %>"><%= icon %>&nbsp;<%= msg %></div>
    <%  } %>

    <div class="card" style="max-width:520px;">
        <div class="card-title" style="color:#c0392b;">
            <span class="icon">&#9888;</span> Delete Student
        </div>

        <div class="alert" style="background:#fff8e1; border-color:#f0a500; color:#7d5a00; margin-bottom:1.5rem;">
            &#9888;&nbsp; This action is <strong>irreversible</strong>.
            The student record will be permanently deleted.
        </div>

        <form action="DeleteStudentServlet" method="post"
              onsubmit="return confirm('Are you sure you want to permanently delete this student record?');">
            <div class="form-group" style="margin-bottom:1.5rem;">
                <label for="studentID">Student ID <span style="color:#c0392b">*</span></label>
                <input type="number" id="studentID" name="studentID"
                       placeholder="Enter the Student ID to delete" required min="1">
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-danger">&#10006; &nbsp;Delete Record</button>
                <a href="index.jsp" class="btn btn-outline">&#8592; &nbsp;Cancel</a>
            </div>
        </form>
    </div>
</main>

<%@ include file="footer.jsp" %>
</body>
</html>
