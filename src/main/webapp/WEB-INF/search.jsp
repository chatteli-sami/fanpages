<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <title>Search Results</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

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
        transform: translateY(-4px);
        transition: 0.3s ease-in-out;
        box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
      }
    </style>
  </head>
  <body>
    <div class="container py-5">
      <h2 class="mb-4 text-primary animate__animated animate__fadeInDown">
        Search Results for '<span class="fw-bold">${keyword}</span>'
      </h2>

      <div class="row g-4 animate__animated animate__fadeInUp">
        <c:forEach items="${results}" var="celeb">
          <div class="col-md-6 col-lg-4">
            <div class="card card-hover p-3 h-100">
              <h5 class="card-title">
                <a
                  href="/celebrity/${celeb.id}"
                  class="text-decoration-none text-primary"
                >
                  <c:out value="${celeb.name}" />
                </a>
              </h5>
              <p class="text-muted mb-1">
                <strong>Page Manager:</strong>
                <c:out value="${celeb.user.userName}" />
              </p>
              <p class="text-muted">
                <strong>Followers:</strong>
                <c:out value="${celeb.followerCount}" />
              </p>
            </div>
          </div>
        </c:forEach>
      </div>

      <div class="mt-4">
        <a href="/home" class="btn btn-outline-secondary"> ← Back to Home </a>
      </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  </body>
</html>
