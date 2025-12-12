package com.poly.websocket;

import com.poly.model.Message;
import jakarta.websocket.*;
import jakarta.websocket.server.PathParam;
import jakarta.websocket.server.ServerEndpoint;

import java.io.IOException;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

@ServerEndpoint(
        value = "/json/chat/{username}",
        encoders = {MessageEncoder.class},
        decoders = {MessageDecoder.class}
)
public class JsonChatServerEndpoint {

    private static final Map<String, Session> sessions = Collections.synchronizedMap(new HashMap<>());

    // Hàm gửi tin nhắn
    private void broadcast(Message message) {
        sessions.values().forEach(session -> {
            if (session.isOpen()) {
                try {
                    session.getBasicRemote().sendObject(message);
                } catch (IOException | EncodeException e) {
                    e.printStackTrace();
                }
            }
        });
    }

    @OnOpen
    public void onOpen(@PathParam("username") String username, Session session) {
        // Lưu username vào session để dùng sau này
        session.getUserProperties().put("username", username);

        if (sessions.containsKey(username)) {
            // Nếu trùng tên thì đóng kết nối
            try {
                session.close(new CloseReason(CloseReason.CloseCodes.VIOLATED_POLICY, "Username exists"));
            } catch (IOException e) { e.printStackTrace(); }
        } else {
            sessions.put(username, session);
            // Thông báo có người mới vào (Type 0)
            // Lưu ý: count = sessions.size() để cập nhật số người online
            Message msg = new Message("đã tham gia phòng chat!", 0, username, sessions.size());
            broadcast(msg);
        }
    }

    @OnMessage
    public void onMessage(Message message, Session session) {
        String username = (String) session.getUserProperties().get("username");

        // Server tự điền thông tin người gửi để đảm bảo chính xác
        message.setSender(username);
        message.setCount(sessions.size());

        // Chuyển tiếp tin nhắn cho mọi người
        broadcast(message);
    }

    @OnClose
    public void onClose(Session session) {
        String username = (String) session.getUserProperties().get("username");
        if (username != null) {
            sessions.remove(username);
            // Thông báo người rời đi (Type 1)
            Message msg = new Message("đã rời phòng chat.", 1, username, sessions.size());
            broadcast(msg);
        }
    }

    @OnError
    public void onError(Session session, Throwable throwable) {
        try {
            if (session.isOpen()) session.close();
        } catch (IOException e) { e.printStackTrace(); }
    }
}