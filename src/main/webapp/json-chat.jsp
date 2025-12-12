<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>JSON Chat WebSocket (JSP)</title>
    <style>
        body { font-family: sans-serif; }
        #messages {
            height: 350px;
            overflow-y: scroll;
            border: 1px solid #333;
            padding: 10px;
            margin-bottom: 10px;
            background-color: #fff;
        }
        .msg-join { color: blue; font-style: italic; font-size: 0.9em; }
        .msg-leave { color: red; font-style: italic; font-size: 0.9em; }
        .msg-chat { color: black; margin: 5px 0; }
        .sender-name { font-weight: bold; color: #0066cc; }
        .system-info { margin-bottom: 10px; font-weight: bold; }
    </style>
</head>
<body onload="init()">
    <h2>JSON Chat Room (JSP Version)</h2>

    <div class="system-info">
        Online Users: <span id="client-count" style="color: green;">0</span>
    </div>
    <hr>

    <div id="messages"></div>

    <input type="text" id="message" placeholder="Nhập tin nhắn..." style="width: 70%; padding: 5px;">
    <button onclick="send()" style="padding: 5px 15px;">Gửi</button>

    <script type="text/javascript">
            var websocket = null;
            var username = null;

            function init() {
                // Hỏi tên user
                while (username === null || username.trim() === "") {
                    username = prompt("Nhập tên của bạn:");
                }

                // 👇 QUAN TRỌNG: Tự động lấy tên Project (/Lab8) bằng Javascript thuần
                // Cách này máy nào cũng chạy được, không lo lỗi ${} nữa
                var pathName = window.location.pathname;
                var contextPath = pathName.substring(0, pathName.indexOf("/", 1));

                // Tạo đường dẫn kết nối
                // Tự động lấy tên Project (/Lab8) từ thanh địa chỉ
                var pathName = window.location.pathname;
                var contextPath = pathName.substring(0, pathName.indexOf("/", 1));

                // Tạo đường dẫn chuẩn: ws://localhost:7070/Lab8/text/chat
                var wsUrl = "ws://" + window.location.host + contextPath + "/text/chat";
                console.log("Đang kết nối tới: " + wsUrl);

                try {
                    websocket = new WebSocket(wsUrl);
                } catch (e) {
                    alert("Lỗi đường dẫn WebSocket: " + e);
                    return;
                }

                websocket.onopen = function() {
                    console.log("Đã kết nối thành công!");
                };

                websocket.onmessage = function(event) {
                    try {
                        var msg = JSON.parse(event.data);
                        var messagesDiv = document.getElementById("messages");
                        var content = "";

                        // Cập nhật số người
                        if (msg.count !== undefined) {
                            document.getElementById("client-count").innerText = msg.count;
                        }

                        // Hiển thị tin nhắn
                        if (msg.type === 0) {
                            content = '<div class="msg-join">👉 <b>' + msg.sender + '</b> đã tham gia.</div>';
                        } else if (msg.type === 1) {
                            content = '<div class="msg-leave">🚪 <b>' + msg.sender + '</b> đã rời đi.</div>';
                        } else if (msg.type === 2) {
                            content = '<div class="msg-chat"><span class="sender-name">' + msg.sender + ':</span> ' + msg.text + '</div>';
                        }
                        messagesDiv.innerHTML += content;
                        messagesDiv.scrollTop = messagesDiv.scrollHeight;
                    } catch (e) {
                        console.log("Lỗi xử lý tin nhắn", e);
                    }
                };

                websocket.onerror = function(event) {
                    console.log("Lỗi WebSocket", event);
                    // Nếu kết nối thất bại thì không hiện alert làm phiền, chỉ log ra console
                };

                websocket.onclose = function() {
                    document.getElementById("client-count").innerText = "Offline";
                };
            }

            function send() {
                var input = document.getElementById("message");
                var text = input.value;

                if (websocket && websocket.readyState === WebSocket.OPEN) {
                    if (text.trim() !== "") {
                        var msg = {
                            text: text,
                            type: 2,
                            sender: username,
                            count: 0
                        };
                        websocket.send(JSON.stringify(msg));
                        input.value = "";
                    }
                } else {
                    alert("Chưa kết nối được Server! Hãy thử F5 lại trang web.");
                }
            }

            // Bấm Enter để gửi
            document.getElementById("message").addEventListener("keypress", function(event) {
                if (event.key === "Enter") send();
            });
        </script>
</body>
</html>