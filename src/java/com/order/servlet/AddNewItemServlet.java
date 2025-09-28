package com.order.servlet;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.UUID;

@WebServlet(name = "AddNewItemServlet", urlPatterns = {"/AddNewItemServlet"})
public class AddNewItemServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        process(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        process(request, response);
    }

    private void process(HttpServletRequest request, HttpServletResponse response) throws IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

        // ----- Read form inputs -----
        String itemName = n(request.getParameter("itemName"));
        String category = n(request.getParameter("category"));
        String[] features = request.getParameterValues("features");
        String size = n(request.getParameter("size"));
        int quantity = pInt(request.getParameter("quantity"), 1);
        double unitPrice = pDouble(request.getParameter("unitPrice"), 0.0);
        double total = quantity * unitPrice;

        StringBuilder featureStr = new StringBuilder();
        if (features != null && features.length > 0) {
            for (int i = 0; i < features.length; i++) {
                if (i > 0) featureStr.append(", ");
                featureStr.append(features[i]);
            }
        } else {
            featureStr.append("-");
        }

        // ----- Create orderId for chat room -----
        String orderId = UUID.randomUUID().toString();
        String ctx = request.getContextPath();
        long ts = System.currentTimeMillis(); // cache-buster for iframe urls

        // ----- Render page -----
        PrintWriter out = response.getWriter();
        out.println("<!DOCTYPE html>");
        out.println("<html><head><meta charset='UTF-8'><title>Order Summary</title>");
        out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css' rel='stylesheet'>");
        out.println("</head><body class='bg-light'>");
        out.println("<div class='container py-4'>");

        out.println("<h2>Order Summary</h2><hr>");
        out.println("<p><b>Item:</b> " + esc(itemName) + "</p>");
        out.println("<p><b>Category:</b> " + esc(category) + "</p>");
        out.println("<p><b>Features:</b> " + esc(featureStr.toString()) + "</p>");
        out.println("<p><b>Size:</b> " + (size.isEmpty() ? "-" : esc(size)) + "</p>");
        out.println("<p><b>Quantity:</b> " + quantity + "</p>");
        out.println("<p><b>Unit Price:</b> " + unitPrice + "</p>");
        out.println("<p><b>Total:</b> " + total + "</p>");
        out.println("<p><a href='" + ctx + "/updateltem.jsp'>Back to form</a></p>");

        out.println("<hr>");
        out.println("<h3>Courier Chat</h3>");
        out.println("<p>Order ID: " + esc(orderId) + "</p>");

        // ---- Buyer chat embedded (same room) ----
        out.println("<iframe src='" + ctx + "/courierChat.jsp?orderId=" + orderId + "&role=buyer&t=" + ts + "' "
                + "width='100%' height='460' style='border:1px solid #dee2e6;border-radius:10px'></iframe>");

        // ---- Courier link (opens in new tab) ----
        out.println("<p class='mt-2'>Courier page: <a target='_blank' href='" + ctx
                + "/courierChat.jsp?orderId=" + orderId + "&role=courier&t=" + ts + "'>open</a></p>");

        out.println("</div></body></html>");
    }

    // ---------- helpers ----------
    private static String n(String s) { return (s == null) ? "" : s; }

    private static int pInt(String s, int dv) {
        try { return Integer.parseInt(s); } catch (Exception e) { return dv; }
    }

    private static double pDouble(String s, double dv) {
        try { return Double.parseDouble(s); } catch (Exception e) { return dv; }
    }

    private static String esc(String s) {
        return s.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
}
