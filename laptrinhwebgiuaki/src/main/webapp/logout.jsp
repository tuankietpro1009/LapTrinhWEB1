<%@ page contentType="text/html;charset=UTF-8" %>
<%
    // Bước 1: Vẫn gọi Java để xóa sạch vé đăng nhập của tài khoản hiện tại
    session.invalidate();
%>

<!-- Bước 2: Dùng JavaScript để ép trình duyệt tự động quay về trang đăng nhập -->
<script>
    window.location.href = "login.jsp";
</script>