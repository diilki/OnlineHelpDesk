<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Details</title>
    <link rel="stylesheet" href="styles/support.css">
    <link rel="stylesheet" href="styles/header.css">
    
    <style>
        /* Popup Modal Styles */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0, 0, 0, 0.4);
        }

        .modal-content {
            background-color: #fff;
            margin: 10% auto;
            padding: 20px;
            border: 1px solid #888;
            width: 400px;
            border-radius: 10px;
            position: relative;
        }

        .close-btn {
            color: #aaa;
            float: right;
            font-size: 28px;
            font-weight: bold;
            cursor: pointer;
        }

        .close-btn:hover {
            color: red;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 5px;
        }

        .form-group input {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
            
        }

        .form-actions {
            text-align: center;
        }
    </style>
</head>
<body>



<div class="main-container">
    <aside>
    <h2>Support Agent Dashboard</h2>
    
    <ul class="nav-links">
        <li><a href="adminDashboard.jsp"><img src="images/speedometer2.jpg" width="20px" height="20px" > Dashboard</a></li>
                    <li><a href="GetAllServlet"> <img src="images/person-lines-fill.jpg" width="20px" height="20px">Tickets</a></li>
                    <li><a href="tickets.jsp"><img src="images/ticket-perforated-fill.jpg" width="20px" height="20px"> Articles</a></li>
                    <li><a href="feedbackReply.jsp"><img src="images/person.jpg" width="20px" height="20px"> Profile</a></li>
    </ul>
</aside>


    <div class="content">
        <div class="container">
            <h1>Ticket Table</h1>
            <table id="employeeTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Contact No</th>
                        <th>Email</th>
                        <th>Description</th>
                         <th>Reply</th>
                         <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="emp" items="${allEmployees}">
                        <tr>
                            <td>${emp.id}</td>
                            <td>${emp.name}</td>
                            <td>${emp.age}</td>
                            <td>${emp.gender}</td>
                            <td>${emp.contact_number}</td>
                            <td>${emp.occupation}</td>
                            <td>${emp.salary}</td>
                            <td>${emp.email}</td>
                            <td>
                                <button class="btn edit-btn"
                                        onclick="openUpdateModal('${emp.id}', '${emp.name}', '${emp.occupation}', '${emp.salary}')">
                                    Update
                                </button>
                                <form action="DeleteServlet" method="post" class="action-form">
                                    <input type="hidden" name="id" value="${emp.id}">
                                    <button type="submit" class="btn remove-btn">Remove</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Popup Modal -->
<div id="updateModal" class="modal">
    <div class="modal-content">
        <span class="close-btn" onclick="closeUpdateModal()">&times;</span>
        <h2>Update Employee</h2>
        <form action="UpdateServlet" method="post">
            <input type="hidden" id="modal-id" name="id">

            <div class="form-group">
                <label for="modal-name">Name</label>
                <input type="text" id="modal-name" name="name" readonly>
            </div>

            <div class="form-group">
                <label for="modal-occupation">Occupation</label>
                <input type="text" id="modal-occupation" name="occupation" required>
            </div>

            <div class="form-group">
                <label for="modal-salary">Salary</label>
                <input type="number" id="modal-salary" name="salary" required>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn edit-btn">Update</button>
            </div>
        </form>
    </div>
</div>

<script>
    function openUpdateModal(id, name, occupation, salary) {
        document.getElementById("modal-id").value = id;
        document.getElementById("modal-name").value = name;
        document.getElementById("modal-occupation").value = occupation;
        document.getElementById("modal-salary").value = salary;

        document.getElementById("updateModal").style.display = "block";
    }

    function closeUpdateModal() {
        document.getElementById("updateModal").style.display = "none";
    }

    window.onclick = function (event) {
        let modal = document.getElementById("updateModal");
        if (event.target === modal) {
            modal.style.display = "none";
        }
    }
</script>



</body>
</html>