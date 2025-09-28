package com.order.servlet;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.concurrent.*;

@WebServlet(name="SendMessageServlet", urlPatterns={"/SendMessageServlet"})
public class SendMessageServlet extends HttpServlet {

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
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json;charset=UTF-8");

        String orderId = req.getParameter("orderId");
        String sender  = req.getParameter("sender");   // "buyer" / "courier"
        String text    = req.getParameter("text");

        if (orderId == null || sender == null || text == null || text.isBlank()) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            resp.getWriter().write("{\"ok\":false}");
            return;
        }

        var store = getStore(req);
        store.putIfAbsent(orderId, new CopyOnWriteArrayList<>());
        store.get(orderId).add(new Message(sender, text.trim()));

        resp.getWriter().write("{\"ok\":true}");
    }
}


