<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Articles</title>
    <link rel="stylesheet" href="styles/header.css">
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f0f2f5, #e6ecf0);
            margin: 0;
            padding: 0;
        }

        .layout {
            display: flex;
            min-height: calc(100vh - 120px);
        }

        aside {
            width: 20%;
            background-color: #ffffff;
            padding: 30px 20px;
            box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1);
        }

        aside h1 {
            font-size: 24px;
            margin-bottom: 10px;
        }

        aside p {
            color: #777;
            margin-bottom: 20px;
        }

        .nav-links {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .nav-links li {
            margin-bottom: 18px;
        }

        .nav-links a {
            text-decoration: none;
            color: #333;
            font-size: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px;
            border-radius: 8px;
            transition: background 0.3s, color 0.3s;
        }

        .nav-links a:hover {
            background-color: #f0f0f0;
            color: #3f51b5;
            font-weight: bold;
        }

        main {
            flex-grow: 1;
            padding: 20px;
        }

        main h2 {
            font-size: 30px;
            text-align: center;
            padding-bottom: 20px;
        }

        .articles-container {
            margin-left: 57px;
            width: 1050px;
            display: flex;
            flex-direction: column;
            gap: 30px;
        }

        .card {
            background: #fff;
            padding: 20px;
            height: 250px;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
        }

        .actions {
            margin-top: 10px;
            display: flex;
            gap: 10px;
        }

        .update-btn, .delete-btn {
       		 margin-top:15px;
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .update-btn {
            background-color: #2196f3;
            color: white;
        }
		
		.update-btn:hover {
            background-color: #1976d2;
        }
        .delete-btn {
            background-color: #f44336;
            color: white;
        }
        .delete-btn:hover {
            background-color: #d32f2f;
        }

        /* MODERN MODAL STYLING */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background: rgba(0, 0, 0, 0.5);
        }

        .modal-content {
            background-color: #ffffff;
            margin: 5% auto;
            padding: 30px 40px;
            border-radius: 12px;
            width: 45%;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            transition: all 0.3s ease-in-out;
        }

        .modal-content.show {
            transform: scale(1.03);
        }

        .close {
            float: right;
            font-size: 26px;
            border: none;
            background: none;
            cursor: pointer;
            color: #333;
        }

        .modal-content h3 {
            margin-top: 0;
            font-size: 24px;
            color: #3f51b5;
         	text-align:center;
            padding-bottom: 10px;
        }

        .modal-content form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .modal-content label {
            font-weight: bold;
            color: #444;
        }

        .modal-content input[type="text"],
        .modal-content textarea {
            width: 100%;
            padding: 10px 12px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 15px;
            transition: border 0.3s;
        }

        .modal-content input[type="text"]:focus,
        .modal-content textarea:focus {
            border-color: #3f51b5;
            outline: none;
        }

        .modal-content textarea {
            resize: vertical;
            min-height: 120px;
        }

        .modal-content button[type="submit"] {
            background-color: #3f51b5;
            color: white;
            border: none;
            padding: 12px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .modal-content button[type="submit"]:hover {
            background-color: #2e3da6;
        }

        @media (max-width: 768px) {
            .layout {
                flex-direction: column;
            }

            aside {
                width: 100%;
            }

            .articles-container {
                margin-left: 0;
                width: 100%;
            }

            .modal-content {
                width: 90%;
            }
        }
    </style>
</head>
<body>

<jsp:include page="header.jsp" />

<div class="layout">
    <aside>
        <h1>All Articles</h1>
        <p>Welcome, 👋</p>
        <ul class="nav-links">
            <li><a href="SAdashboard.jsp"><img src="images/speedometer2.jpg" width="20"> DashBoard</a></li>
            <li><a href="GetAllServlet"><img src="images/tickets.jpg" width="20px" height="20px"> Tickets</a></li>
            <li><a href="SAprofile.jsp"><img src="images/person.jpg" width="20"> Profile</a></li>
            
        </ul>
    </aside>

    <main>
        <h2>All Articles</h2>

        <div class="articles-container">
            <c:forEach var="article" items="${allarticles}">
                <div class="card">
                    <h3>${article.title}</h3><br>
                    <p class="date">Published on: ${article.date}</p><br>
                    <p>${article.content}</p>
                    <div class="actions">
                        
                        </form>
                    </div>
                </div>
            </c:forEach>
        </div>

        <!-- Modal -->
        <div id="updateModal" class="modal">
            <div class="modal-content" id="modalContentBox">
                <button class="close" onclick="closeModal()">&times;</button>
                <h3>Update Article</h3>
                <form id="updateForm" action="ArticleUpdateServelt" method="post">
                    <input type="hidden" name="aid" id="modalAid">
                    
                    <label for="modalTitle">Title</label>
                    <input type="text" id="modalTitle" name="title" readonly>

                    <label for="modalDate">Publish Date</label>
                    <input type="text" id="modalDate" name="date">

                    <label for="modalContent">Content</label>
                    <textarea id="modalContent" name="content"></textarea>

                    <button type="submit">Publish Article</button>
                </form>
            </div>
        </div>
    </main>
</div>

<jsp:include page="footer.jsp" />

<script>
    function openModal(aid, title, date, content) {
        document.getElementById('modalAid').value = aid;
        document.getElementById('modalTitle').value = title;
        document.getElementById('modalDate').value = date;
        document.getElementById('modalContent').value = content;

        const modal = document.getElementById('updateModal');
        const modalBox = document.getElementById('modalContentBox');
        modal.style.display = 'block';
        setTimeout(() => modalBox.classList.add('show'), 10);
    }

    function closeModal() {
        const modal = document.getElementById('updateModal');
        const modalBox = document.getElementById('modalContentBox');
        modalBox.classList.remove('show');
        setTimeout(() => modal.style.display = 'none', 300);
    }

    window.onclick = function(event) {
        const modal = document.getElementById('updateModal');
        const modalBox = document.getElementById('modalContentBox');
        if (event.target === modal) {
            modalBox.classList.remove('show');
            setTimeout(() => modal.style.display = 'none', 300);
        }
    };
</script>

</body>
</html>
