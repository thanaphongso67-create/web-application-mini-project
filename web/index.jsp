<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Submitted Data</title>
</head>
<body>
    <h2>Form Submission Result</h2>
    <p><b>Food Name:</b> <%= request.getParameter("foodName") %></p>
    <p><b>Food Type:</b> <%= request.getParameter("foodType") %></p>
    <p><b>Taste:</b> <%= request.getParameter("taste") %></p>
    <p><b>Price:</b> <%= request.getParameter("price") %> Baht</p>

    <p><b>Nutrition:</b>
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
    </p>
</body>
</html>
