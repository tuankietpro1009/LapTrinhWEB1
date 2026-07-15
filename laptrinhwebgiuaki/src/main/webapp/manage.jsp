<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.dhv.Course" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Cửa Hàng Xe TPHCM</title>
    <!-- Nhận diện file CSS kính mờ -->
    <link rel="stylesheet" href="style.css">
    
    <style>
        .manage-container { width: 90%; max-width: 1000px; }
        .form-inline { display: flex; gap: 15px; margin-bottom: 25px; flex-wrap: wrap; }
        .form-inline .form-group { margin-bottom: 0; }
        .form-inline .form-group:nth-child(2) { flex: 1; } 
        .form-inline .form-group:nth-child(3) { flex: 2; } 
        .form-inline button { width: auto; padding: 0 30px; margin: 0; height: 45px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; color: white; background: rgba(255, 255, 255, 0.1); backdrop-filter: blur(10px); border-radius: 10px; overflow: hidden; }
        th, td { padding: 15px; border-bottom: 1px solid rgba(255,255,255,0.2); text-align: left; }
        th { background: rgba(255,255,255,0.2); font-weight: bold; font-size: 16px; }
        td button { background: rgba(255, 71, 87, 0.8); border: none; padding: 8px 15px; color: white; border-radius: 5px; cursor: pointer; font-weight: bold; width: auto; margin: 0; }
        td button:hover { background: rgba(255, 71, 87, 1); box-shadow: 0 0 10px rgba(255, 71, 87, 0.5); }
    </style>
</head>
<body>
    <div class="container manage-container">
        <h1>Cửa Hàng Xe TPHCM</h1>

        <div style="text-align: right; margin-bottom: 20px;">
            <a href="logout.jsp" style="color: white; text-decoration: none; padding: 10px 20px; background: rgba(255, 255, 255, 0.2); border: 1px solid rgba(255,255,255,0.4); border-radius: 5px; font-weight: bold; transition: 0.3s;">
                Đăng xuất
            </a>
        </div>
        
        <form action="CourseServlet" method="POST" class="form-inline">
            <input type="hidden" name="action" value="add">
            
            <div class="form-group">
                <input type="text" name="name" placeholder="Tên xe (VD: Honda Wave, Moto PKL...)" required>
            </div>
            
            <div class="form-group">
                <!-- Đổi gợi ý để gộp chung Tình trạng & Giá tiền -->
                <input type="text" name="description" placeholder="Tình trạng & Giá (VD: Lên tay thắng real, phuộc xịn - 20 Củ)">
            </div>
            
            <button type="submit">Thêm xe</button>
        </form>

        <table>
            <tr>
                <!-- Đổi ID thành STT -->
                <th>STT</th>
                <th>Tên Xe</th>
                <!-- Đổi tiêu đề cột -->
                <th>Tình trạng & Giá bán</th>
                <th>Thao tác</th>
            </tr>
            <% 
                List<Course> courses = (List<Course>) request.getAttribute("courseList");
                if(courses != null) {
                    // Tạo một biến đếm bắt đầu từ 1
                    int stt = 1; 
                    for(Course c : courses) { 
            %>
            <tr>
                <!-- In ra số thứ tự tăng dần đều 1, 2, 3... -->
                <td><%= stt++ %></td>
                <td><%= c.getName() %></td>
                <td><%= c.getDescription() %></td>
                <td>
                    <form action="CourseServlet" method="POST" style="display:inline; margin: 0;">
                        <input type="hidden" name="action" value="delete">
                        <!-- ID thật của Database vẫn được giữ ở đây nhưng giấu đi, để lúc xóa không bị nhầm xe -->
                        <input type="hidden" name="id" value="<%= c.getId() %>">
                        <button type="submit" onclick="return confirm('Bạn có chắc chắn muốn xóa xe này?')">Xóa</button>
                    </form>
                </td>
            </tr>
            <% 
                    } 
                } 
            %>
        </table>
    </div>
</body>
</html>