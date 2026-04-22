<%
    Object loggedInUser = session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        response.sendRedirect("auth?action=login");
    } else {
        response.sendRedirect("products");
    }
%>
