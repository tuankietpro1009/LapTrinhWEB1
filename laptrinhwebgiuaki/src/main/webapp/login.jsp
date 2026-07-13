<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head> 
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
    <!-- Nhận diện file CSS kính mờ dùng chung với trang Đăng ký -->
    <link rel="stylesheet" href="style.css">  
</head>

<body>
    <div class="container">
        <!-- action có thể là LoginServlet tùy thuộc vào cấu hình Java của bạn -->
        <form id="login-form" action="LoginServlet" method="POST">
            <h1>Login</h1>

            <div class="form-group">
                <label for="login-username">Username</label>
                <input type="text" id="login-username" name="username" placeholder="Enter Username">
                <small></small>
            </div>
            
            <div class="form-group">
                <label for="login-password">Password</label>
                <input type="password" id="login-password" name="password" placeholder="Enter password">
                <small></small>
            </div>
            
            <button type="submit">Login</button>

            <!-- Nút điều hướng quay lại trang đăng ký -->
            <p style="text-align: center; margin-top: 20px; color: rgba(255, 255, 255, 0.7); font-size: 14px;">
                Don't have an account? <a href="dangky.jsp" style="color: #fff; font-weight: bold; text-decoration: none;">Register</a>
            </p>
        </form>
    </div>

    <!-- Script riêng cho trang Đăng nhập để bắt lỗi tức thì -->
    <script>
        const loginForm = document.getElementById("login-form");
        const user = document.getElementById("login-username");
        const pass = document.getElementById("login-password");

        function showError(input, message){
            const formGroup = input.parentElement;
            formGroup.className = "form-group error";
            const small = formGroup.querySelector("small");
            small.innerText = message;
        }

        function showSuccess(input) {
            const formGroup = input.parentElement;
            formGroup.className = "form-group success";
        }

        // Bắt lỗi khi click ra ngoài cho Username
        user.addEventListener("blur", function() {
            if(user.value.trim() === "") showError(user, "Username is required");
            else showSuccess(user);
        });

        // Bắt lỗi khi click ra ngoài cho Password
        pass.addEventListener("blur", function() {
            if(pass.value.trim() === "") showError(pass, "Password is required");
            else showSuccess(pass);
        });

        // Bắt lỗi khi bấm nút Login
        loginForm.addEventListener("submit", function (e){
            let isValid = true;
            if(user.value.trim() === "") { 
                showError(user, "Username is required"); 
                isValid = false; 
            }
            if(pass.value.trim() === "") { 
                showError(pass, "Password is required"); 
                isValid = false; 
            }

            // Nếu có ô trống, chặn không cho gửi dữ liệu
            if(!isValid) {
                e.preventDefault(); 
            }
        });
    </script>
</body>
</html>