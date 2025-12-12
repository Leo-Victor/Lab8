<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Lab 8 - WebSocket Menu</title>
    <style>
        body { font-family: sans-serif; text-align: center; padding-top: 50px; }
        h1 { color: #f27125; } /* Màu cam FPT */
        .menu-container {
            display: inline-block;
            border: 1px solid #ccc;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .btn {
            display: block;
            width: 250px;
            padding: 15px;
            margin: 10px;
            text-decoration: none;
            color: white;
            background-color: #007bff;
            border-radius: 5px;
            font-size: 18px;
            transition: background 0.3s;
        }
        .btn:hover { background-color: #0056b3; }
        .btn-json { background-color: #28a745; }
        .btn-json:hover { background-color: #1e7e34; }
    </style>
</head>
<body>

    <div class="menu-container">
        <h1>FPT Polytechnic - Lab 8</h1>
        <p>Lập trình Java 4 - WebSocket</p>
        <hr>

        <a href="websocket-client.jsp" class="btn">💬 Bài 1 & 2: Text Chat</a>

        <a href="json-chat.jsp" class="btn btn-json">🚀 Bài 3 & 4: JSON Chat</a>
    </div>

</body>
</html>