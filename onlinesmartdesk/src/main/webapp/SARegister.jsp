<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - SmartDesk</title>
    <link rel="stylesheet" href="styles/SARegister.css">
</head>
<body>

    <div class="register-container">
        <div class="register-box">
            <h1>Welcome to SmartDesk</h1>
            <p class="tagline">Your smart support companion starts here.</p>

            <form action="UserInsertServlet" method="post">
                <div class="form-group">
                    <label for="name">Name</label>
                    <input type="text" name="name" id="name" placeholder="Enter your name" required>
                </div>

                <div class="form-group">
                    <label for="age">Age</label>
                    <input type="text" name="age" id="age" placeholder="Enter your age" required>
                </div>

                <div class="form-group">
                    <label for="phone">Phone</label>
                    <input type="text" name="phone" id="phone" placeholder="Enter your phone number" required>
                </div>

                <div class="form-group gender-group">
                    <label>Gender</label>
                    <div class="gender-options">
                        <input type="radio" id="male" name="gender" value="male" required>
                        <label for="male">Male</label>
                        <input type="radio" id="female" name="gender" value="female">
                        <label for="female">Female</label>
                    </div>
                </div>

                <div class="form-group">
                    <label for="gmail">Email</label>
                    <input type="email" name="gmail" id="gmail" placeholder="Enter your email" required>
                </div>

                <div class="form-group">
                  <label for="password">Password</label>
                    <input type="password" name="password" id="password" placeholder="Enter your password" required>
                </div>
                
                

                <button type="submit" class="btn">Sign Up</button>

                <p class="sign-in-link">Already have an account? <a href="SAlogin.jsp">Sign In</a></p>
            </form>
        </div>
    </div>
  
</body>
</html>
