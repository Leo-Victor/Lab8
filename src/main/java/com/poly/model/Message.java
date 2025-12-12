package com.poly.model;

import lombok.*;

@Getter
@Setter

@AllArgsConstructor
@NoArgsConstructor
public class Message {
    private String text;
    private int type;      // 0: Join, 1: Leave, 2: Chat
    private String sender;
    private int count;
}
