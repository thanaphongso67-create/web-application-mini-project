package com.order.servlet;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.concurrent.*;

@WebServlet(name="FetchMessagesServlet", urlPatterns={"/FetchMessagesServlet"})
public class FetchMessagesServlet extends HttpServlet {

    @SuppressWarnings("unchecked")
    private ConcurrentHashMap<String, CopyOnWriteArrayList<Message>> getStore(HttpServletRequest req) {
        Object obj = getServletContext().getAttribute("MSG_STORE");
        if (obj == null) {
            obj = new ConcurrentHashMap<String, CopyOnWriteArrayList<Message>>();
            getServletContext().setAttribute("MSG_STORE", obj);
        }
        return (ConcurrentHashMap<String, CopyOnWriteArrayList<Message>>) obj;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json;charset=UTF-8");

        String orderId = req.getParameter("orderId");
        if (orderId == null) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            resp.getWriter().write("[]");
            return;
        }

        var list = getStore(req).getOrDefault(orderId, new CopyOnWriteArrayList<>());

        // build simple JSON
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < list.size(); i++) {
            Message m = list.get(i);
            sb.append("{")
              .append("\"sender\":\"").append(escape(m.getSender())).append("\",")
              .append("\"text\":\"").append(escape(m.getText())).append("\",")
              .append("\"ts\":").append(m.getTs())
              .append("}");
            if (i < list.size() - 1) sb.append(",");
        }
        sb.append("]");
        resp.getWriter().write(sb.toString());
    }

    private static String escape(String s) {
        return s.replace("\\", "\\\\").replace("\"", "\\\"")
                .replace("\n", "\\n").replace("\r", "");
    }
}
