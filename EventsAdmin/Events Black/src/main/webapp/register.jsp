<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html><html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Events Admin • Registro</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"></head>
<body class="bg-light"><nav class="navbar navbar-expand-lg bg-white border-bottom">
  <div class="container">
    <a class="navbar-brand text-dark" href="${pageContext.request.contextPath}/events">Events Admin</a>
    <div class="ms-auto d-flex gap-2 align-items-center">
      <a class="btn btn-link btn-sm text-decoration-none link-dark" href="${pageContext.request.contextPath}/events">Ver eventos</a>
      <c:if test="${sessionScope.role == 'ADMIN'}">
        <a class="btn rounded-0 btn-dark btn-sm" href="${pageContext.request.contextPath}/admin/events">Events Admin</a>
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
<div class="container py-5" style="max-width:540px;"><div class="card shadow-sm border-0"><div class="card-body">
<h1 class="h4 mb-3">Crear cuenta</h1>
<c:if test="${param.err != null}"><div class="alert alert-danger py-2">Completa todos los campos.</div></c:if>
<form action="${pageContext.request.contextPath}/auth/register" method="post" class="vstack gap-3">
  <div><label class="form-label">Nombre</label><input class="form-control" type="text" name="name" required></div>
  <div><label class="form-label">Email</label><input class="form-control" type="email" name="email" required></div>
  <div><label class="form-label">Contraseña</label><input class="form-control" type="password" name="password" required></div>
  <div><label class="form-label">Rol (opcional)</label><select class="form-select" name="role"><option value="">USER (por defecto)</option><option value="ADMIN">ADMIN</option></select></div>
  <button class="btn rounded-0 btn-dark w-100">Registrarme</button>
</form>
</div></div></div></body></html>