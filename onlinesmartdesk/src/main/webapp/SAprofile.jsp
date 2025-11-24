<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Support Agent Profile</title>
  <link rel="stylesheet" href="styles/SAProfile.css">
  <link rel="stylesheet" href="styles/header.css">
</head>
<body>
<div class="page-container">
  <jsp:include page="header.jsp" />

  <main>
    <!-- Sidebar -->
    <aside>
      <h2>Support Agent</h2><br>
      <ul class="nav-links">
      <li><a href="SAdashboard.jsp"><img src="images/speedometer2.jpg" width="20px" height="20px" > Dashboard</a></li><br>
        <li><a href="GetAllServlet"><img src="images/tickets.jpg" width="20px" height="20px"> Tickets</a></li><br>
        <li><a href="GetAllServeltArticle"><img src="images/journal-text.jpg" width="20px" height="20px"> Articles</a></li>
       
      </ul>
    </aside>

    <!-- Main Content -->
    <div class="content-wrapper">
      <div class="main-content">
        <h2>Welcome to the Support Agent
         Profile!</h2>
        <div class="user-info">
          <div class="info-item"><label>ID:</label><span>${user.id}</span></div>
          <div class="info-item"><label>Name:</label><span>${user.name}</span></div>
          <div class="info-item"><label>Age:</label><span>${user.age}</span></div>
          <div class="info-item"><label>Gender:</label><span>${user.gender}</span></div>
          <div class="info-item"><label>Contact No:</label><span>${user.phone}</span></div>
          <div class="info-item"><label>Email:</label><span>${user.gmail}</span></div>

          <div class="form-buttons">
            <button class="update-btn" type="button" onclick="openPopup()">Update Details</button>

            
          </div>
        </div>
      </div>

      <div class="right-form">
        <h3>About Smart Desk</h3>
        <p>SmartDesk is your personal hub for technical support. You can raise service requests, browse articles, and stay connected with our help team - all in one place. We're here to make your experience smoother and faster, because your time matters.</p>
      </div>
    </div>

    <!-- Popup Form -->
    <div id="popupForm" class="popup-overlay">
      <div class="popup-content">
        <h2>Update Profile</h2>
        <form action="UpdateProfileServlet" method="post">
          <input type="hidden" name="id" value="${user.id}">
          <input type="hidden" name="name" value="${user.name}">
          <input type="hidden" name="age" value="${user.age}">
          <input type="hidden" name="gender" value="${user.gender}">
          <input type="hidden" name="gmail" value="${user.gmail}">

          <label for="phone">New Contact Number:</label>
          <input type="text" name="phone" value="${user.phone}" required>
          <label for="password">New Password:</label>
          <input type="password" name="password" required>

          <div class="popup-buttons">
            <button type="submit" class="save-btn">Save</button>
            <button type="button" class="cancel-btn" onclick="closePopup()">Cancel</button>
          </div>
        </form>
      </div>
    </div>
  </main>

  <jsp:include page="footer.jsp" />
</div>

<script>
  function openPopup() {
    document.getElementById("popupForm").style.display = "block";
  }

  function closePopup() {
    document.getElementById("popupForm").style.display = "none";
  }
</script>
</body>
</html>
