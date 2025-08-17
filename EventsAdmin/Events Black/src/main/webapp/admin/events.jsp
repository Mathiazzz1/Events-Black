<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html><html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Events Admin • Administración</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"></head>
<body class="bg-light"><nav class="navbar navbar-expand-lg bg-white border-bottom">
  <div class="container">
    <a class="navbar-brand text-dark" href="${pageContext.request.contextPath}/events">Añadir eventos</a>
    <div class="ms-auto d-flex gap-2 align-items-center">
      <a class="btn btn-link btn-sm text-decoration-none link-dark" href="${pageContext.request.contextPath}/events">Ver eventos</a>
      <c:if test="${sessionScope.role == 'ADMIN'}">
        <a class="btn rounded-0 btn-dark btn-sm" href="${pageContext.request.contextPath}/admin/events">Añadir Evento</a>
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
  <div class="row g-4">
    <div class="col-12 col-lg-5">
      <div class="card shadow-sm border-0"><div class="card-body">
        <h2 class="h5 mb-3">Crear evento</h2>
        <c:if test="${param.err != null}"><div class="alert alert-danger py-2">Datos inválidos.</div></c:if>
        <c:if test="${param.ok != null}"><div class="alert alert-success py-2">Evento creado.</div></c:if>
        <form action="${pageContext.request.contextPath}/admin/events" method="post" class="vstack gap-3">
          <div><label class="form-label">Nombre</label><input class="form-control" type="text" name="name" required></div>
          <div><label class="form-label">Fecha</label><input class="form-control" type="date" name="date" required></div>
          <div><label class="form-label">Ubicación</label><input class="form-control" type="text" name="location" required></div>
          <button class="btn rounded-0 btn-dark">Guardar</button>
        </form>
      </div></div>
    </div>
    <div class="col-12 col-lg-7">
      <div class="card shadow-sm border-0"><div class="card-body">
        <h2 class="h5">Eventos</h2>
        <div class="row row-cols-1 row-cols-sm-2 g-3">
          <c:forEach var="e" items="${events}">
            <div class="col">
              <div class="card h-100 shadow-sm border-0">
                <div class="card-body d-flex flex-column">
                  <h3 class="h6 mb-1 text-dark">${e.name}</h3>
                  <div class="text-muted small mb-2">Fecha: ${e.date}</div>
                  <div class="text-muted small mb-3">Lugar: ${e.location}</div>
                  <div class="mt-auto text-end">
                    <form action="${pageContext.request.contextPath}/admin/delete-event" method="post" onsubmit="return confirm('¿Eliminar evento?');" class="d-inline">
                      <input type="hidden" name="id" value="${e.id}">
                      <button class="btn rounded-0 btn-outline-dark btn-sm">Eliminar</button>
                    </form>
                  </div>
                </div>
              </div>
            </div>
          </c:forEach>
        </div>
        <c:if test="${param.deleted != null}"><div class="alert alert-info mt-3 py-2">Evento eliminado.</div></c:if>
      </div></div>
    </div>
  </div>
</div></body></html>