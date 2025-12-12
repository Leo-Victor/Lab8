package com.poly.servlet;


import jakarta.websocket.*;
import jakarta.websocket.server.ServerEndpoint;

import java.io.IOException;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

@ServerEndpoint("/text/chat")
public class TextChatServerEndpoint {

    // Map lưu session: Key là ID, Value là Session
    private static final Map<String, Session> sessions = Collections.synchronizedMap(new HashMap<>());

    // Hàm broadcast gửi chuỗi String (giống trong hình ông gửi)
    private void broadcast(String message) {
        sessions.forEach((id, session) -> {
            // Sửa lỗi: Dùng đúng thư viện thì hàm isOpen() sẽ hoạt động
            if (session.isOpen()) {
                try {
                    session.getBasicRemote().sendText(message);
                } catch (IOException e) {
                    e.printStackTrace();
                }
            }
        });
    }

    @OnOpen
    public void onOpen(Session session) {
        sessions.put(session.getId(), session);
        this.broadcast("Someone joined the chat!");
    }

    @OnMessage
    public void onMessage(String message, Session session) {
        this.broadcast(message);
    }

    @OnClose
    public void onClose(Session session) {
        sessions.remove(session.getId());
        this.broadcast("Someone left the chat!");
    }

    @OnError
    public void onError(Session session, Throwable throwable) {
        try {
            if (session.isOpen()) {
                session.close();
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}