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
    <title>Add Celebrity Page</title>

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
        background: linear-gradient(to right, #f8fbff, #e0f2ff);
        min-height: 100vh;
      }
      .card {
        border-radius: 1rem;
        box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
      }
      .btn-primary {
        background-color: #007bff;
        border: none;
      }
      .btn-primary:hover {
        background-color: #0056b3;
      }
    </style>
  </head>

  <body class="d-flex align-items-center justify-content-center">
    <div class="container py-5">
      <div class="row justify-content-center">
        <div class="col-md-8 col-lg-6 animate__animated animate__fadeInUp">
          <div class="card p-4 bg-white">
            <h1 class="text-center mb-4 text-primary fw-bold">
              New Celebrity Page
            </h1>

            <div class="mb-3 text-end">
              <a href="/home" class="btn btn-outline-secondary btn-sm"
                >← Back to Home</a
              >
            </div>

            <form:form
              action="/celebrities"
              method="post"
              modelAttribute="celebrity"
            >
              <div class="mb-3">
                <form:label path="name" class="form-label">Name</form:label>
                <form:input path="name" type="text" class="form-control" />
                <form:errors path="name" class="text-danger small" />
              </div>

              <div class="mb-3">
                <form:label path="details" class="form-label"
                  >Details</form:label
                >
                <form:textarea
                  path="details"
                  class="form-control"
                  rows="4"
                ></form:textarea>
                <form:errors path="details" class="text-danger small" />
              </div>

              <form:input type="hidden" path="user" value="${user.id}" />

              <div class="d-grid">
                <button type="submit" class="btn btn-primary">Submit</button>
              </div>
            </form:form>
          </div>
        </div>
      </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  </body>
</html>
