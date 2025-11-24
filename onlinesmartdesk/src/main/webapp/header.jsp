<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<header id="header">
    <div class="header-container">
        <div class="logo">
         
                <img src="images/logo.png" alt="Logo" class="logo-img">
          
            <span class="logo-text">Smart Desk</span>
        </div>

        <div class="auth">
			<button onclick="window.location.href='<%= request.getContextPath() %>/logout'" class="signout-btn">
    		<i class="bi bi-box-arrow-right"></i> Sign Out
		</button>


        </div>
    </div>
</header>