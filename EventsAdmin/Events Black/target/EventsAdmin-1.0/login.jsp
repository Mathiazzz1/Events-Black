<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html><html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Events Admin • Login</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"></head>
<body class="bg-light"><nav class="navbar navbar-expand-lg bg-white border-bottom">
  <div class="container">
      <a class="navbar-brand text-dark" href="${pageContext.request.contextPath}/events"><h1>Events BLack</h1></a>
    <div class="ms-auto d-flex gap-2 align-items-center">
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
<div class="container py-5" style="max-width:480px;"><div class="card shadow-sm border-0"><div class="card-body">
<h1 class="h4 mb-3">Iniciar sesión</h1>
<c:if test="${param.err != null}"><div class="alert alert-danger py-2">Credenciales inválidas o sesión requerida.</div></c:if>
<c:if test="${param.ok != null}"><div class="alert alert-success py-2">Registro exitoso. Ya puedes iniciar sesión.</div></c:if>
<form action="${pageContext.request.contextPath}/auth/login" method="post" class="vstack gap-3">
  <div><label class="form-label">Email</label><input class="form-control" type="email" name="email" required></div>
  <div><label class="form-label">Contraseña</label><input class="form-control" type="password" name="password" required></div>
  <button class="btn rounded-0 btn-dark w-100">Entrar</button>
</form>
<hr class="my-4"><p class="mb-0">¿No tienes cuenta? <a class="link-dark" href="${pageContext.request.contextPath}/register.jsp">Regístrate</a></p>
</div></div></div></body></html>