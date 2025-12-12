<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Simple Chat (JSP)</title>
    <style>
        #messages {
            height: 300px;
            overflow-y: scroll;
            border: 1px solid #ccc;
            padding: 10px;
            margin-bottom: 10px;
            background-color: #f9f9f9;
        }
        .message-line { margin: 5px 0; }
    </style>
</head>
<body onload="init()">
    <h2>Text Chat Room (JSP Version)</h2>

    <div id="messages"></div>

    <input type="text" id="message" placeholder="Nhập tin nhắn..." style="width: 60%;">
    <button onclick="send()">Gửi</button>

    <script type="text/javascript">
        var websocket = null;

        function init() {
            // LẤY ĐỘNG CONTEXT PATH: Giúp code chạy đúng dù ông đổi tên project là gì
            var contextPath = "${pageContext.request.contextPath}";

            // Tự động ghép chuỗi: ws://localhost:8080/TenProject/text/chat
            // Tự động lấy tên Project (/Lab8) từ thanh địa chỉ
            var pathName = window.location.pathname;
            var contextPath = pathName.substring(0, pathName.indexOf("/", 1));

            // Tạo đường dẫn chuẩn: ws://localhost:7070/Lab8/text/chat
            var wsUrl = "ws://" + window.location.host + contextPath + "/text/chat";

            console.log("Connecting to: " + wsUrl);
            websocket = new WebSocket(wsUrl);

            websocket.onopen = function() {
                writeToScreen("👉 Đã kết nối tới Server thành công!");
            };

            websocket.onmessage = function(event) {
                writeToScreen(event.data);
            };

            websocket.onerror = function(event) {
                writeToScreen("<span style='color: red;'>Lỗi kết nối!</span>");
            };

            websocket.onclose = function() {
                writeToScreen("<span style='color: orange;'>Đã ngắt kết nối.</span>");
            };
        }

        function send() {
            var input = document.getElementById("message");
            if(input.value.trim() !== "") {
                websocket.send(input.value);
                input.value = ""; // Xóa ô nhập sau khi gửi
            }
        }

        // Hàm phụ trợ để in tin nhắn ra màn hình
        function writeToScreen(message) {
            var messagesDiv = document.getElementById("messages");
            var p = document.createElement("p");
            p.className = "message-line";
            p.innerHTML = message;
            messagesDiv.appendChild(p);
            messagesDiv.scrollTop = messagesDiv.scrollHeight; // Tự cuộn xuống
        }
    </script>
</body>
</html>