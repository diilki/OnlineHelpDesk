<%@ page import="java.util.List" %>
<%@ page import="smartdesk.ticketModel" %>
<%@ page import="smartdesk.ticketcontroller" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Ticket Reply</title>
    <link rel="stylesheet" type="text/css" href="styles/editReply.css">
   
</head>
<body>
<div class="layout-wrapper">
   
  

    <main>
        <div class="form-container">
            <%
                String id = request.getParameter("id");
                List<ticketModel> ticket = ticketcontroller.getById(id);

                if (ticket != null && !ticket.isEmpty()) {
                    ticketModel t = ticket.get(0);
            %>
            <h2>Edit Reply for Ticket ID: <%= t.getId() %></h2>
            <form action="UpdateReplyServlet" method="post">
                <input type="hidden" name="id" value="<%= t.getId() %>">

                <div class="form-group">
                    <label>Name</label>
                    <input type="text" value="<%= t.getName() %>" readonly>
                </div>

                <div class="form-group">
                    <label>Contact No</label>
                    <input type="text" value="<%= t.getContactno() %>" readonly>
                </div>

                <div class="form-group">
                    <label>Email</label>
                    <input type="text" value="<%= t.getEmail() %>" readonly>
                </div>

                <div class="form-group">
                    <label>Description</label>
                    <textarea readonly><%= t.getDescription() %></textarea>
                </div>

                <div class="form-group">
                    <label>Reply</label>
                    <textarea name="reply" rows="5" required><%= t.getReply() != null ? t.getReply() : "" %></textarea>
                </div>

                <div class="form-actions">
                    <input type="submit" value="Update Reply">
                </div>
            </form>
            <%
                } else {
            %>
            <p class="error">No ticket found for the given ID: <%= id %></p>
            <%
                }
            %>
        </div>
    </main>

    
</div>
</body>
</html>

