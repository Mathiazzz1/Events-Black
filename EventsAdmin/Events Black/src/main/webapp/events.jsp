<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html><html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Events Admin • Lista</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"></head>
<body class="bg-light"><nav class="navbar navbar-expand-lg bg-white border-bottom">
  <div class="container">
    <a class="navbar-brand text-dark" href="${pageContext.request.contextPath}/events">Añadir eventos</a>
    <div class="ms-auto d-flex gap-2 align-items-center">
      <a class="btn btn-link btn-sm text-decoration-none link-dark" href="${pageContext.request.contextPath}/events">Ver eventos</a>
      <c:if test="${sessionScope.role == 'ADMIN'}">
      </c:if>
      <c:choose>
        <c:when test="${sessionScope.auth}">
          <form action="${pageContext.request.contextPath}/auth/logout" method="post" class="d-inline">
            <button class="btn rounded-0 btn-outline-dark btn-sm">Salir</button>
          </form>
        </c:when>
        <c:otherwise>
          <a class="btn rounded-0 btn-dark btn-sm" href="${pageContext.request.contextPath}/login.jsp">Login</a>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
</nav>
<div class="container py-4">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h1 class="h4 mb-0">Eventos disponibles</h1>
    <c:if test="${sessionScope.role == 'ADMIN'}"><a class="btn rounded-0 btn-dark btn-sm" href="${pageContext.request.contextPath}/admin/events">Añadir Evento</a></c:if>
  </div>
  <div class="card shadow-sm border-0 p-3">
    <div class="row row-cols-1 row-cols-sm-2 row-cols-lg-3 g-3">
      <c:forEach var="e" items="${events}">
        <div class="col">
          <div class="card h-100 shadow-sm border-0">
            <div class="card-body">
              <h3 class="h6 mb-1 text-dark">${e.name}</h3>
              <div class="text-muted small">Fecha: ${e.date}</div>
              <div class="text-muted small">Lugar: ${e.location}</div>
            </div>
          </div>
        </div>
      </c:forEach>
    </div>
  </div>
  <div class="mt-3 text-muted small">
    <c:forEach var="c" items="${cookieScope}"><c:if test="${c.key == 'lastLogin'}">Último acceso: ${c.value.value}</c:if></c:forEach>
  </div>
</div></body></html>