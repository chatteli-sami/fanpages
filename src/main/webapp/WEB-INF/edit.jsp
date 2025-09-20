<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="ISO-8859-1" />
  <title>Edit Celebrity Page</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

  <style>
    body {
      background: linear-gradient(to right, #f8fbff, #e0f2ff);
    }
    .card {
      border-radius: 1rem;
      box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
    }
    .form-label {
      font-weight: 500;
    }
    .btn-danger {
      margin-top: 1rem;
    }
  </style>
</head>

<body>
  <div class="container py-5">
    <div class="row justify-content-center">
      <div class="col-md-8 col-lg-6 animate__animated animate__fadeInUp">
        <div class="card">
          <div class="card-header bg-primary text-white">
            <h3 class="mb-0"><i class="bi bi-pencil-square me-2"></i>Edit Celebrity Page</h3>
          </div>

          <div class="card-body">
            <form:form action="/celebrities/update/${celebrity.id}" method="post" modelAttribute="celebrity">
              <div class="mb-3">
                <form:label path="name" class="form-label">Name</form:label>
                <form:input path="name" type="text" class="form-control" />
                <form:errors path="name" class="text-danger small" />
              </div>

              <div class="mb-3">
                <form:label path="details" class="form-label">Details</form:label>
                <form:textarea path="details" class="form-control" rows="4" />
                <form:errors path="details" class="text-danger small" />
              </div>

              <form:input type="hidden" path="user" value="${user.id}" />

              <div class="d-flex justify-content-between mt-4">
                <a href="/home" class="btn btn-outline-secondary">
                  <i class="bi bi-x-circle me-1"></i>Cancel
                </a>
                <button type="submit" class="btn btn-primary">
                  <i class="bi bi-save me-1"></i>Submit
                </button>
              </div>
            </form:form>

            <c:if test="${celebrity.user.id == user.id}">
              <form action="/celebrities/delete/${celebrity.id}" method="post" class="text-end mt-3">
                <input type="hidden" name="_method" value="delete">
                <button type="submit" class="btn btn-danger">
                  <i class="bi bi-trash me-1"></i>Delete
                </button>
              </form>
            </c:if>
          </div>
        </div>
      </div>
    </div>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
