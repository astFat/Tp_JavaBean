<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>traitement</title>
</head>
<body>

<jsp:useBean id="etudiant" class="beans.Etudiant" scope="request">
    <jsp:setProperty name="etudiant" property="*" />
</jsp:useBean>

<%
    RequestDispatcher dispatcher = request.getRequestDispatcher("TraitementServlet");
    dispatcher.forward(request, response);
%>

</body>
</html>