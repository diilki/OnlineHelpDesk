<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ticket Details</title>
    <link rel="stylesheet" href="styles/support.css">
    <link rel="stylesheet" href="styles/header.css">
    <style>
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
            margin: 5% auto;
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

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
        }

        .form-actions {
            text-align: center;
        }

        .form-actions input[type="submit"] {
            background-color: #004080;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .form-actions input[type="submit"]:hover {
            background-color: #003366;
        }
    </style>
</head>
<body>
<jsp:include page="header.jsp" />
<main>
<div class="main-container">
    <aside>
        <h2>Support Agent</h2><br><br>
        <ul class="nav-links">
            <li><a href="SAdashboard.jsp"><img src="images/speedometer2.jpg" width="20px" height="20px"> Dashboard</a></li><br>
            <li><a href="GetAllServeltArticle"><img src="images/person-lines-fill.jpg" width="20px" height="20px"> Articles</a></li><br>
            <li><a href="SAprofile.jsp"><img src="images/person.jpg" width="20px" height="20px"> Profile</a></li>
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
                    <c:forEach var="ticket" items="${alltickets}">
                        <tr>
                            <td>${ticket.id}</td>
                            <td>${ticket.name}</td>
                            <td>${ticket.contactno}</td>
                            <td>${ticket.email}</td>
                            <td>${ticket.description}</td>
                            <td>${ticket.reply}</td>
                            <td class="actions">
                                <a href="javascript:void(0);" onclick="openModal('${ticket.id}', '${ticket.name}', '${ticket.contactno}', '${ticket.email}', '${ticket.description}', '${ticket.reply}')">Edit</a>
                                <a href="deleteReply?id=${ticket.id}" onclick="return confirm('Delete this ticket?')">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Modal Popup -->
<div id="editModal" class="modal">
    <div class="modal-content">
        <span class="close-btn" onclick="closeModal()">&times;</span>
        <h2>Edit Reply</h2>
        <form id="editForm" action="UpdateReplyServlet" method="post" onsubmit="return validateReply()">
            <input type="hidden" id="ticketId" name="id">

            <div class="form-group">
                <label>Name</label>
                <input type="text" id="ticketName" readonly>
            </div>

            <div class="form-group">
                <label>Contact No</label>
                <input type="text" id="ticketContact" readonly>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="text" id="ticketEmail" readonly>
            </div>

            <div class="form-group">
                <label>Description</label>
                <textarea id="ticketDescription" rows="3" readonly></textarea>
            </div>

            <div class="form-group">
                <label>Reply</label>
                <textarea name="reply" id="ticketReply" rows="5"></textarea>
            </div>

            <div class="form-actions">
                <input type="submit" value="Update Reply">
            </div>
        </form>
    </div>
</div>

<!-- JavaScript to control the modal -->
<script>
    function openModal(id, name, contact, email, description, reply) {
        document.getElementById("ticketId").value = id;
        document.getElementById("ticketName").value = name;
        document.getElementById("ticketContact").value = contact;
        document.getElementById("ticketEmail").value = email;
        document.getElementById("ticketDescription").value = description;
        document.getElementById("ticketReply").value = reply || "";

        document.getElementById("editModal").style.display = "block";
    }

    function closeModal() {
        document.getElementById("editModal").style.display = "none";
    }

    // Close modal on outside click
    window.onclick = function(event) {
        const modal = document.getElementById("editModal");
        if (event.target === modal) {
            closeModal();
        }
    };

    // Validation function for the reply field
    function validateReply() {
        const reply = document.getElementById("ticketReply").value.trim();
        if (reply === "") {
            alert("Reply field cannot be empty.");
            return false; // Prevent form submission
        }
        return true; // Allow form submission
    }
</script>

</main>
<jsp:include page="footer.jsp" />
</body>
</html>
