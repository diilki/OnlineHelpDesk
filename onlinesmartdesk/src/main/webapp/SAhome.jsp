<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Smart Desk</title>
  <link rel="stylesheet" href="styles/home.css"/>
</head>
<body>

  <!-- Background Video -->
  <video autoplay muted loop id="bgVideo">
    <source src="images/homevideo.mp4" type="video/mp4" />
  </video>

  <!-- Navigation -->
  <nav class="navbar">
    <div class="logo">SmartDesk</div>
    <div class="nav-links">
      <a href="about.jsp">About</a>
      
    </div>
  </nav>

  <!-- Overlay Content -->
  <div class="overlay">
    <div class="hero-section">
      <h1>Welcome to SmartDesk</h1>
      <p>Effortless IT help starts here</p>
      <div class="center-buttons">
        <button onclick="signIn()">Sign In</button>
        <button onclick="signUp()">Sign Up</button>
      </div>
    </div>
  </div>

  <!-- JavaScript for navigation -->
  <script>
    function signIn() {
      document.body.style.transition = "opacity 1s ease-out";
      document.body.style.opacity = "0";
      setTimeout(function () {
        location.href = "SAlogin.jsp";
      }, 1000);
    }

    function signUp() {
      document.body.style.transition = "opacity 1s ease-out";
      document.body.style.opacity = "0";
      setTimeout(function () {
        location.href = "SARegister.jsp";
      }, 1000);
    }
  </script>
</body>
</html>
