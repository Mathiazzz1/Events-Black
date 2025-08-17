<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<% String target=(session.getAttribute("auth")!=null && Boolean.TRUE.equals(session.getAttribute("auth")))? "events":"login.jsp"; response.sendRedirect(request.getContextPath()+"/"+target); %>
