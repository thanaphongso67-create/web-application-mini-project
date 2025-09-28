package com.order.servlet;

import java.time.Instant;

public class Message {
    private final String sender; // "buyer" or "courier"
    private final String text;
    private final long ts;

    public Message(String sender, String text) {
        this.sender = sender;
        this.text = text;
        this.ts = Instant.now().toEpochMilli();
    }
    public String getSender() { return sender; }
    public String getText()   { return text; }
    public long getTs()       { return ts; }
}
