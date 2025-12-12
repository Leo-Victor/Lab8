<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Simple Chat UI</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: #f8f9fa; padding-top: 50px; }
        .chat-box { max-width: 600px; margin: auto; background: white; border: 1px solid #ddd; border-radius: 8px; overflow: hidden; }
        #messages { height: 300px; overflow-y: scroll; padding: 15px; border-bottom: 1px solid #eee; }
        .message-line { padding: 5px 10px; border-bottom: 1px solid #f1f1f1; }
        .message-line:last-child { border-bottom: none; }
    </style>
</head>
<body onload="init()">
    <div class="container">
        <div class="chat-box shadow-sm">
            <div class="bg-primary text-white p-3">
                <h5 class="m-0">💬 Text Chat (Bài 1 & 2)</h5>
            </div>

            <div id="messages"></div>

            <div class="input-group p-3 bg-light">
                <input type="text" id="message" class="form-control" placeholder="Nhập tin nhắn...">
                <button class="btn btn-primary" onclick="send()">Gửi</button>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        var websocket = null;
        function init() {
            // Logic kết nối giữ nguyên
            var pathName = window.location.pathname;
            var contextPath = pathName.substring(0, pathName.indexOf("/", 1));
            var wsUrl = "ws://" + window.location.host + contextPath + "/text/chat";

            try { websocket = new WebSocket(wsUrl); } catch(e) {}

            websocket.onopen = function() { appendMessage("✅ <i>Đã kết nối tới Server!</i>"); };
            websocket.onmessage = function(event) { appendMessage(event.data); };
            websocket.onerror = function() { appendMessage("❌ <i>Lỗi kết nối!</i>"); };
        }

        function send() {
            var input = document.getElementById("message");
            if(input.value.trim() !== "") {
                websocket.send(input.value);
                input.value = "";
                input.focus();
            }
        }

        function appendMessage(msg) {
            var div = document.getElementById("messages");
            div.innerHTML += '<div class="message-line">' + msg + '</div>';
            div.scrollTop = div.scrollHeight;
        }

        document.getElementById("message").addEventListener("keypress", function(e) {
            if (e.key === "Enter") send();
        });
    </script>
</body>
</html>