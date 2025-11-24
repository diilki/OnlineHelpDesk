<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Support Agent Dashboard</title>
    <link rel="stylesheet" href="styles/SAdashboard.css">
    <link rel="stylesheet" href="styles/header.css">
</head>
<body>

    <jsp:include page="header.jsp" />

    <main class="main-container">
        <!-- Sidebar: DO NOT CHANGE -->
        <aside>
            <h2>Support Agent</h2><br>
            <p>Welcome, Agent 👋</p><br>
            <ul class="nav-links">
                <a href="SupportAgentDashboard.jsp"><img src="images/speedometer2.jpg" width="20px" height="20px"> Dashboard</a><br><br>
                <li><a href="GetAllServlet"><img src="images/tickets.jpg" width="20px" height="20px"> Tickets</a></li><br>
                <li><a href="GetAllServeltArticle"><img src="images/person-lines-fill.jpg" width="20px" height="20px"> Articles</a></li><br>
                <li><a href="SAprofile.jsp"><img src="images/person.jpg" width="20px" height="20px"> Profile</a></li>
            </ul>
        </aside>

        <!-- Dashboard Content -->
        <div class="content colorful-dashboard">

            <!-- Welcome Banner -->
            <div class="welcome-section">
                <div class="welcome-text">
                    <h1>Welcome Back, Agent 👋</h1>
                    <p>Your mission is to resolve tickets, share knowledge, and support customers better.</p>
                </div>
                <div class="welcome-image">
                    <img src="images/agent.png" alt="Support Agent" />
                </div>
            </div>

            <!-- Summary Cards -->
            <div class="summary-cards">
                <div class="summary-card red">
                    <h2>18</h2><br>
                    <p>Open Tickets</p>
                </div>
                <div class="summary-card green">
                    <h2>62</h2>
                    <p>Resolved Tickets</p>
                </div>
                <div class="summary-card yellow">
                    <h2>5</h2>
                    <p>Pending Reviews</p>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="dashboard-actions">
                <a href="GetAllServlet" class="action-card">
                    <img src="images/tickets.jpg">
                    <h3>Manage Tickets</h3>
                    <p>Track and update support tickets</p>
                </a>

                <a href="GetAllServeltArticle" class="action-card">
                    <img src="images/journal-text.jpg">
                    <h3>Knowledge Base</h3>
                    <p>Edit and publish helpful articles</p>
                </a>

                <a href="SAprofile.jsp" class="action-card">
                    <img src="images/person.jpg">
                    <h3>Your Profile</h3>
                    <p>Update your information</p>
                </a>
            </div>

            <!-- Video Section -->
            <div class="video-section">
                <h2>Support Tips & Training</h2>
                <iframe width="90%" height="315" src="images/dashboard.mp4" type="video/mp4"  title="Support Training" frameborder="0" allowfullscreen></iframe>
            </div>

        </div>
    </main>

    <jsp:include page="footer.jsp" />
</body>
</html>

