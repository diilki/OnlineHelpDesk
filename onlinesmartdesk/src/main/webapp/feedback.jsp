<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Help Desk Feedback</title>
    <link rel="stylesheet" type="text/css" href="styles/feedback.css">
    <link rel="stylesheet" href="styles/header.css">
    <style>
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
        }

        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
    </style>
    <script>
        function validateFeedbackForm() {
            const name = document.getElementById("name").value.trim();
            const email = document.getElementById("email").value.trim();
            const contact = document.getElementById("contact").value.trim();
            const comments = document.getElementById("comments").value.trim();

            const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            const contactPattern = /^\d{10}$/;

            if (name === "" || email === "" || comments === "") {
                alert("Name, Email, and Comments are required.");
                return false;
            }

            if (!emailPattern.test(email)) {
                alert("Please enter a valid email address.");
                return false;
            }

            if (contact !== "" && !contactPattern.test(contact)) {
                alert("Contact number must be 10 digits.");
                return false;
            }

            return true;
        }
    </script>
</head>
<body>
    <jsp:include page="header.jsp" />

    <main>
        <div class="feedback-form">
            <h2>We Value Your Feedback</h2>
            <form action="FeedBackInsertServlet" method="post" onsubmit="return validateFeedbackForm()">
                <label for="name">Name *</label>
                <input type="text" id="name" name="name" placeholder="Enter your full name" required>

                <label for="email">Email *</label>
                <input type="text" id="email" name="email" placeholder="Enter your email" required>

                <label for="contact">Contact Number</label>
                <input type="text" id="contact" name="contact" placeholder="Enter your contact number" maxlength="15">

                <label for="rating">Rating</label>
                <select id="rating" name="rating">
                    <option value="5">★★★★★ Excellent</option>
                    <option value="4">★★★★☆ Good</option>
                    <option value="3">★★★☆☆ Average</option>
                    <option value="2">★★☆☆☆ Poor</option>
                    <option value="1">★☆☆☆☆ Very Poor</option>
                </select>

                <label for="comments">Comments *</label>
                <textarea id="comments" name="comments" placeholder="Please leave your comments here..." required></textarea>

                <button type="submit">Submit Feedback</button>
            </form>
        </div>
    </main>

    <jsp:include page="footer.jsp" />
</body>
</html>
