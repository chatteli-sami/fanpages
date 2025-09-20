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
    <title>View Celebrity</title>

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
      .card {
        border-radius: 1rem;
        box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
      }
      .btn-follow {
        background-color: #0d6efd;
        color: white;
      }
      .btn-follow:hover {
        background-color: #0b5ed7;
      }
      .btn-edit {
        background-color: #ffc107;
        color: #212529;
      }
      .btn-edit:hover {
        background-color: #e0a800;
      }
    </style>
  </head>

  <body class="d-flex align-items-center justify-content-center">
    <div class="container py-5">
      <div class="row justify-content-center">
        <div class="col-md-8 animate__animated animate__fadeInUp">
          <div class="card p-4 bg-white">
            <h1 class="mb-3 text-primary fw-bold">
              <c:out value="${celebrity.name}" />
            </h1>

            <div class="mb-3 text-end">
              <a href="/home" class="btn btn-outline-secondary btn-sm"
                >← Back to Home</a
              >
            </div>

            <div class="mb-4">
              <p>
                <strong>Page Manager:</strong>
                <c:out value="${celebrity.user.userName}" />
              </p>
              <p>
                <strong>Contact:</strong>
                <c:out value="${celebrity.user.email}" />
              </p>
              <p>
                <strong>Details:</strong> <c:out value="${celebrity.details}" />
              </p>
            </div>

            <div class="mb-4">
              <c:if test="${not isFollowing}">
                <form
                  method="post"
                  action="${pageContext.request.contextPath}/celebrity/${celebrity.id}/follow"
                >
                  <button type="submit" class="btn btn-follow btn-sm">
                    Follow
                  </button>
                </form>
              </c:if>
              <c:if test="${isFollowing}">
                <p class="text-success small">
                  You are following this celebrity.
                </p>
              </c:if>
            </div>

            <div class="mb-4">
              <h5 class="fw-semibold text-secondary">Follower List</h5>
              <ul class="list-group list-group-flush">
                <c:forEach var="follower" items="${followerList}">
                  <li class="list-group-item px-0">
                    <strong>${follower.user.userName}</strong> —
                    ${follower.user.email}
                  </li>
                </c:forEach>
              </ul>
            </div>

            <div class="text-end">
              <c:if test="${celebrity.user.id == user.id}">
                <a
                  href="/celebrities/edit/${celebrity.id}"
                  class="btn btn-edit btn-sm"
                  >Edit</a
                >
              </c:if>
            </div>
          </div>
        </div>
      </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  </body>
</html>
