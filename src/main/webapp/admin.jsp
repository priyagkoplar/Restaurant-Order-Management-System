<%
    // Check if session exists and admin is logged in
    if (session == null || session.getAttribute("adminUsername") == null) {
        // Redirect to admin login page if not logged in
        response.sendRedirect("admin_login.jsp");
        return;
    }
%>

<!-- Your admin dashboard HTML here -->
<h1>Welcome, <%= session.getAttribute("adminUsername") %>!</h1>
