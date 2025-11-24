<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - SmartDesk</title>
    <link rel="stylesheet" href="styles/SAlogin.css">
</head>
<body>

    <div class="login-container">
        <div class="login-box">
            <h1>Sign into SmartDesk</h1>
            <p class="tagline">"Great help begins with a smart connection."</p>

            <form action="loginServlet" method="post">
                <div class="form-group">
                    <label for="gmail">Email</label>
                    <input type="email" name="gmail" id="gmail" placeholder="Enter your email" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" name="password" id="password" placeholder="Enter your password" required>
                </div>

                <button type="submit" class="btn">Sign In</button>

                <p class="sign-up-link">Don't have an account? <a href="SARegister.jsp">Sign Up</a></p>
            </form>
        </div>
    </div>
</body>
</html>
