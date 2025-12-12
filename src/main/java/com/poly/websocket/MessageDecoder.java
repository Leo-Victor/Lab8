package com.poly.websocket;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.poly.model.Message;
import jakarta.websocket.DecodeException;
import jakarta.websocket.Decoder;
import jakarta.websocket.EndpointConfig;

import java.io.IOException;

public class MessageDecoder implements Decoder.Text<Message> {
    private static final ObjectMapper mapper = new ObjectMapper();

    @Override
    public Message decode(String s) throws DecodeException {
        try {
            return mapper.readValue(s, Message.class);
        } catch (IOException e) {
            throw new DecodeException(s, "Unable to decode message", e);
        }
    }

    @Override
    public boolean willDecode(String s) {
        return (s != null);
    }

    @Override public void init(EndpointConfig config) {}
    @Override public void destroy() {}
}