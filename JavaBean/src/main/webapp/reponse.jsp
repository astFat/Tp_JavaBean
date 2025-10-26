<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Résultat</title>
</head>
<body>
    <h1>Résultat du traitement</h1>
    
    <jsp:useBean id="etudiant" class="beans.Etudiant" scope="request" />
    
    <p><strong>Nom :</strong> 
    <jsp:getProperty name="etudiant" property="nom" />
    </p>
    
    <p><strong>Prénom :</strong> 
    <jsp:getProperty name="etudiant" property="prenom" />
    </p>
    
    <p><strong>Note obtenue :</strong> 
    <jsp:getProperty name="etudiant" property="note" /> / 20
    </p>
    
</body>
</html>