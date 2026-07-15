<%@ page contentType="text/html;charset=UTF-8" %>
<%
    session.invalidate();
    response.sendRedirect("farmer-login.jsp?success=Logged out successfully");
%>