<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>FanPges - Home</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        html, body {
            height: 100%;
            margin: 0;
            background-color: #f0f2f5;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .navbar {
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        .hero-section {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            height: calc(100vh - 100px); /* Account for navbar and footer */
            width: 100%;
            background: linear-gradient(135deg, #4e54c8, #8f94fb);
            color: white;
            text-align: center;
            padding: 40px;
        }
        .hero-section h1 {
            font-size: 3rem;
        }
        .btn-glow {
            background-color: #ffffff;
            color: #4e54c8;
            border: none;
            padding: 12px 25px;
            font-weight: bold;
            border-radius: 30px;
            margin-top: 20px;
            transition: 0.3s ease;
        }
        .btn-glow:hover {
            background-color: #e0e0ff;
            box-shadow: 0 0 10px rgba(255,255,255,0.8);
        }
        footer {
            background-color: #212529;
            color: #adb5bd;
            padding: 20px;
            text-align: center;
            width: 100%;
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4">
        <a class="navbar-brand" href="#">FanPges</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link active" href="#">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Explore</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Sign Up</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Log In</a></li>
            </ul>
        </div>
    </nav>

    <!-- Hero Section -->
    <div class="hero-section">
        <h1>Welcome to FanPges</h1>
        <p class="lead">Dashboards that honor your fandoms with flair and function.</p>
        <a href="/user" class="btn btn-glow">Explore Now</a>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 FanPges. Designed for fans, led by visionaries.</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
