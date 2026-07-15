<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
    <head> 
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register</title>
    <!-- Nhận diện file CSS của bạn -->
    <link rel="stylesheet" href="style.css">  
</head>

<body>
    <div class="container">
        <!-- 1. Thêm action="RegisterServlet" và method="POST" để gửi dữ liệu cho Java -->
        <form id="registration-form" action="RegisterServlet" method="POST">
            <h1>Register</h1>

            <div class="form-group">
                <label for="username">Username</label>
                <!-- 2. Bắt buộc phải có name="username" -->
                <input type="text" id="username" name="username" placeholder="Enter Username">
                <small></small>
            </div>

            <div class="form-group">
                <label for="email">Email</label>
                <!-- 2. Bắt buộc phải có name="email" -->
                <input type="email" id="email" name="email" placeholder="Enter Email">
                <small></small>
            </div>
            
            <div class="form-group">
                <label for="password">Password</label>
                <!-- 2. Bắt buộc phải có name="password" -->
                <input type="password" id="password" name="password" placeholder="Enter password">
                <small></small>
            </div>
            
            <div class="form-group">
                <label for="confirmPassword">Confirm Password</label>
                <input type="password" id="confirmPassword" placeholder="Confirm Password">
                <small></small>
            </div>
            
            <button type="submit">Register</button>

            <div style="text-align: center; margin-top: 20px; font-size: 14px; color: rgba(255, 255, 255, 0.8);">
                Already have an account? <a href="login.jsp" style="color: white; font-weight: bold; text-decoration: none; transition: 0.3s;">Login</a>
            </div>
        </form>
    </div>

    <!-- Nhận diện file JS của bạn -->
    <script src="index.js"></script>
</body>
</html>
