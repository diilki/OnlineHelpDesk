<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Smart Desk Support Agent</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(to right, #000428, #004e92);
      color: white;
    }

    .navbar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 20px 60px;
      background: linear-gradient(to right, #000428, #004e92);
    }

    .logo {
      font-size: 24px;
      font-weight: bold;
    }

    .nav-links {
      display: flex;
      list-style: none;
      gap: 30px;
    }

    .nav-links a {
      text-decoration: none;
      color: white;
      font-weight: 500;
      transition: color 0.3s ease;
    }

    .nav-links a:hover,
    .nav-links a.active {
      color: #00e0ff;
    }

    .homepage {
      display: flex;
      flex-direction: row;
      height: calc(100vh - 80px);
      overflow: hidden;
    }

    .slider-hero {
      flex: 1;
      position: relative;
      overflow: hidden;
    }

    .slider-hero img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: opacity 1s ease-in-out;
    }

    .hero-content {
      flex: 1;
      display: flex;
      flex-direction: column;
      justify-content: center;
      padding: 60px;
      background: linear-gradient(to right, #000428, #004e92);
    }

    .title {
      font-size: 48px;
      font-weight: 700;
      color: #00e0ff;
    }

    .subtitle {
      font-size: 28px;
      margin: 10px 0 20px;
    }

    .hero-content p {
      font-size: 16px;
      color: #ccc;
      margin-bottom: 30px;
    }

    .buttons {
      display: flex;
      gap: 15px;
    }

    .btn-outline {
      padding: 12px 30px;
      border: 2px solid #00e0ff;
      color: #00e0ff;
      text-decoration: none;
      font-weight: bold;
      border-radius: 8px;
      transition: all 0.3s ease;
      background: transparent;
    }

    .btn-outline:hover {
      background: #00e0ff;
      color: black;
    }

    @media screen and (max-width: 768px) {
      .homepage {
        flex-direction: column;
      }

      .slider-hero, .hero-content {
        flex: none;
        height: 50vh;
      }

      .hero-content {
        padding: 30px;
      }
    }

    .articles-section {
      padding: 40px 20px;
      max-width: 1200px;
      margin: auto;
      background: #f7f7f7;
      color: #000;
    }

    .articles-section h2 {
      text-align: center;
      margin-bottom: 20px;
    }

    .article-slider {
      display: flex;
      overflow-x: auto;
      scroll-behavior: smooth;
      gap: 16px;
    }

    .article-slider::-webkit-scrollbar {
      height: 8px;
    }

    .article-slider::-webkit-scrollbar-thumb {
      background: #888;
      border-radius: 4px;
    }

    .card {
      background: #fff;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
      flex: 0 0 300px;
      padding: 16px;
    }

    .card img {
      width: 100%;
      border-radius: 8px;
    }

    .card h3 {
      margin: 10px 0;
    }

    .card p {
      color: #555;
    }

    .card button {
      background-color: #4CAF50;
      color: white;
      border: none;
      padding: 8px 12px;
      cursor: pointer;
      margin-top: 10px;
    }

    .card button:hover {
      background-color: #45a049;
    }

    .nav-buttons {
      display: flex;
      justify-content: center;
      gap: 10px;
      margin-top: 10px;
    }

    .nav-buttons button {
      font-size: 24px;
      background-color: #4CAF50;
      color: white;
      border: none;
      padding: 6px 12px;
      cursor: pointer;
      border-radius: 50%;
    }

    .modal {
      display: none;
      position: fixed;
      z-index: 999;
      left: 0;
      top: 0;
      width: 100%;
      height: 100%;
      overflow: auto;
      background-color: rgba(0,0,0,0.7);
    }

    .modal-content {
      background-color: #fff;
      margin: 10% auto;
      padding: 20px;
      width: 90%;
      max-width: 600px;
      border-radius: 10px;
      color: #000;
    }

    .close {
      float: right;
      font-size: 28px;
      font-weight: bold;
      cursor: pointer;
    }
  </style>
  <link rel="stylesheet" href="styles/header.css">
</head>
<body>
<jsp:include page="header.jsp" />
<main>
 

  <section class="homepage">
    <div class="slider-hero">
     
    </div>
    <div class="hero-content">
      <h1 class="title">Welcome to Smart Desk</h1>
      <h2 class="subtitle">Your Gateway to Smarter Agent</h2>
      <p>Explore and reply users' questions</p>
      <div class="buttons">
        <a class="btn-outline" href="SAdashboard.jsp">Get Started</a>
       
      </div>
    </div>
  </section>

  
 
  </main>

 <jsp:include page="footer.jsp" />
</body>
</html>