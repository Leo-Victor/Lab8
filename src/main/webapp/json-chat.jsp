<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chat Room Pro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body { background-color: #f0f2f5; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .chat-container { max-width: 800px; margin: 30px auto; background: #fff; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); overflow: hidden; }
        .chat-header { background: #0d6efd; color: white; padding: 15px; display: flex; justify-content: space-between; align-items: center; }
        .online-badge { background: #28a745; color: white; padding: 5px 10px; border-radius: 20px; font-size: 0.9em; font-weight: bold; }

        #messages { height: 450px; overflow-y: auto; padding: 20px; background-color: #e9eff5; display: flex; flex-direction: column; gap: 10px; }

        /* Tin nhắn chung */
        .message-bubble { max-width: 70%; padding: 10px 15px; border-radius: 20px; position: relative; word-wrap: break-word; font-size: 15px; }
        .sender-name { font-size: 0.75em; margin-bottom: 2px; color: #555; font-weight: bold; display: block; }

        /* Tin nhắn của mình (Bên phải, màu xanh) */
        .my-message { align-self: flex-end; background-color: #0d6efd; color: white; border-bottom-right-radius: 5px; }
        .my-message .sender-name { color: #e0e0e0; text-align: right; display: none; } /* Ẩn tên mình cho gọn */

        /* Tin nhắn người khác (Bên trái, màu trắng) */
        .other-message { align-self: flex-start; background-color: #ffffff; color: #333; border: 1px solid #ddd; border-bottom-left-radius: 5px; }

        /* Thông báo hệ thống (Join/Leave) */
        .system-msg { align-self: center; background-color: rgba(0,0,0,0.1); padding: 5px 15px; border-radius: 50px; font-size: 0.85em; color: #666; font-style: italic; margin: 10px 0; }

        .chat-input-area { padding: 15px; background: #fff; border-top: 1px solid #ddd; display: flex; gap: 10px; }
    </style>
</head>
<body onload="init()">

    <div class="container">
        <div class="chat-container">
            <div class="chat-header">
                <div>
                    <i class="fas fa-comments me-2"></i>
                    <span id="room-name" style="font-size: 1.2em; font-weight: bold;">Phòng Chat Cộng Đồng</span>
                </div>
                <div class="online-badge">
                    <i class="fas fa-user-friends me-1"></i> <span id="client-count">0</span> Online
                </div>
            </div>

            <div id="messages">
                <div class="system-msg">Chào mừng bạn đến với phòng chat!</div>
            </div>

            <div class="chat-input-area">
                <input type="text" id="message" class="form-control" placeholder="Nhập tin nhắn..." autocomplete="off">
                <button onclick="send()" class="btn btn-primary px-4"><i class="fas fa-paper-plane"></i> Gửi</button>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        var websocket = null;
        var username = null;

        function init() {
            while (username === null || username.trim() === "") {
                username = prompt("Nhập tên hiển thị của bạn:");
            }
            // Hiển thị tên phòng kèm tên user
            document.getElementById("room-name").innerText = "Chatting as: " + username;

            // --- LOGIC KẾT NỐI (GIỮ NGUYÊN NHƯ ĐÃ FIX) ---
            var pathName = window.location.pathname;
            var contextPath = pathName.substring(0, pathName.indexOf("/", 1));
            var wsUrl = "ws://" + window.location.host + contextPath + "/json/chat/" + username;

            try {
                websocket = new WebSocket(wsUrl);
            } catch (e) {
                alert("Lỗi đường dẫn: " + e); return;
            }

            websocket.onopen = function() { console.log("Connected!"); };

            websocket.onmessage = function(event) {
                try {
                    var msg = JSON.parse(event.data);
                    var messagesDiv = document.getElementById("messages");
                    var content = "";

                    // Cập nhật số người online
                    if (msg.count !== undefined) {
                        document.getElementById("client-count").innerText = msg.count;
                    }

                    // Xử lý hiển thị
                    if (msg.type === 0) { // Join
                        content = `<div class="system-msg"><i class="fas fa-sign-in-alt"></i> <b>${msg.sender}</b> đã tham gia.</div>`;
                    } else if (msg.type === 1) { // Leave
                        content = `<div class="system-msg"><i class="fas fa-sign-out-alt"></i> <b>${msg.sender}</b> đã rời đi.</div>`;
                    } else if (msg.type === 2) { // Chat
                        // Kiểm tra xem tin nhắn của mình hay người khác
                        if (msg.sender === username) {
                            // Tin nhắn của mình (Bên phải)
                            content = `
                                <div class="message-bubble my-message">
                                    ${msg.text}
                                </div>`;
                        } else {
                            // Tin nhắn người khác (Bên trái)
                            content = `
                                <div class="message-bubble other-message">
                                    <span class="sender-name">${msg.sender}</span>
                                    ${msg.text}
                                </div>`;
                        }
                    }

                    // Thêm vào giao diện
                    messagesDiv.insertAdjacentHTML('beforeend', content);
                    messagesDiv.scrollTop = messagesDiv.scrollHeight; // Tự cuộn xuống

                } catch (e) {
                    console.log("Lỗi parse JSON", e);
                }
            };

            websocket.onclose = function() {
                document.getElementById("client-count").innerText = "Offline";
            };
        }

        function send() {
            var input = document.getElementById("message");
            var text = input.value;

            if (websocket && websocket.readyState === WebSocket.OPEN && text.trim() !== "") {
                var msg = { text: text, type: 2, sender: username, count: 0 };
                websocket.send(JSON.stringify(msg));
                input.value = "";
                input.focus();
            }
        }

        document.getElementById("message").addEventListener("keypress", function(event) {
            if (event.key === "Enter") send();
        });
    </script>
</body>
</html>