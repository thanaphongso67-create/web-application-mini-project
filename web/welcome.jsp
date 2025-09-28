<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Submitted Data</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        table { border-collapse: collapse; width: 50%; }
        th, td { border: 1px solid #ddd; padding: 8px; }
        th { background-color: #f2f2f2; }
    </style>
</head>
<body>
    <h2>Form Submission Result</h2>
    <table>
        <tr>
            <th>Field</th>
            <th>Value</th>
        </tr>
        <tr>
            <td>Food Name</td>
            <td><%= request.getParameter("foodName") %></td>
        </tr>
        <tr>
            <td>Food Type</td>
            <td><%= request.getParameter("foodType") %></td>
        </tr>
        <tr>
            <td>Taste</td>
            <td><%= request.getParameter("taste") %></td>
        </tr>
        <tr>
            <td>Price</td>
            <td><%= request.getParameter("price") %> Baht</td>
        </tr>
        <tr>
            <td>Nutrition</td>
            <td>
                <%
                    String[] nutrition = request.getParameterValues("nutrition");
                    if (nutrition != null) {
                        for (int i = 0; i < nutrition.length; i++) {
                            out.print(nutrition[i]);
                            if (i < nutrition.length - 1) out.print(", ");
                        }
                    } else {
                        out.print("None selected");
                    }
                %>
            </td>
        </tr>
    </table>
</body>
</html>

