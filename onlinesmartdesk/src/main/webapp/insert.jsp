<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Raise a Ticket - Help Desk</title>
<link rel="stylesheet" type="text/css" href="styles/raiseticket.css">
</head>
<body>

<div class="form-container">
    <h2>Ticket Details</h2>
    <form action="InsertServlet" method="post">
        <table>
            <tr>
                <td>Name :</td>
                <td><input type="text" name="name" required></td>
            </tr>
            <tr>
                <td>Contact No :</td>
                <td><input type="text" name="contactno" required></td>
            </tr>
            <tr>
                <td>Email :</td>
                <td><input type="email" name="email" required></td>
            </tr>
            <tr>
                <td>Description :</td>
                <td><textarea name="description" required></textarea></td>
            </tr>
        </table>
        <input type="submit" name="submit" value="Submit">
    </form>
</div>

</body>
</html>
