<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%> <%@ page isErrorPage="true" %> <%@ taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %> <%@ taglib prefix="form"
uri="http://www.springframework.org/tags/form"%> <%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Fan Pages</title>

    <link
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
      rel="stylesheet"
    />
    <link
      rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"
    />
    <style>
      body {
        background: linear-gradient(to right, #f0f4ff, #e8f0fe);
        min-height: 100vh;
      }
      .card-hover:hover {
        transform: translateY(-5px);
        transition: 0.3s ease-in-out;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
      }
      .search-bar input {
        border-radius: 0.5rem 0 0 0.5rem;
      }
      .search-bar button {
        border-radius: 0 0.5rem 0.5rem 0;
      }
    </style>
  </head>
  <body>
    <div class="container py-5">
      <div
        class="d-flex justify-content-between align-items-center mb-4 animate__animated animate__fadeInDown"
      >
        <h1 class="fw-bold text-primary">
          Welcome, <c:out value="${user.userName}" />
        </h1>
        <div>
          <a href="/logout" class="btn btn-outline-secondary me-2">Logout</a>
          <a href="/celebrities/new" class="btn btn-primary"
            >+ Add Celebrity Page</a
          >
        </div>
      </div>

      <form
        action="/search"
        method="get"
        class="mb-4 animate__animated animate__fadeIn"
      >
        <div class="input-group search-bar">
          <input
            type="text"
            name="keyword"
            class="form-control"
            placeholder="Search celebrity..."
          />
          <button type="submit" class="btn btn-primary">Search</button>
        </div>
      </form>

      <div class="row g-4 animate__animated animate__fadeInUp">
        <c:forEach var="celebrity" items="${celebrites}">
          <div class="col-md-6 col-lg-4">
            <div class="card card-hover h-100 shadow-sm p-3">
              <h5 class="card-title">
                <a
                  href="/celebrity/${celebrity.id}"
                  class="text-decoration-none text-primary"
                >
                  <c:out value="${celebrity.name}" />
                </a>
              </h5>
              <p class="text-muted mb-1">
                <strong>Page Manager:</strong>
                <c:out value="${celebrity.user.userName}" />
              </p>
              <p class="text-muted">
                <strong>Followers:</strong>
                <c:out value="${celebrity.followerCount}" />
              </p>
            </div>
          </div>
        </c:forEach>
      </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  </body>
</html>
