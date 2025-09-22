<%--
  Created by IntelliJ IDEA.
  User: DELL
  Date: 29/08/2025
  Time: 23:14
  To change this template use File | Settings | File Templates.
--%>


<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>



<html>

<body>
<h2>Crea Nuovo Admin</h2>

<!-- Mostra il messaggio di successo o errore se disponibile -->
<c:if test="${not empty message}">
  <div class="alert">
    <p>${message}</p>
  </div>
</c:if>

<!-- Form per creare un nuovo Admin -->

<form:form modelAttribute="admin" method="post" servletRelativeAction="/creaAdmin" autocomplete="off">
  <table>

    <tr>
      <td>Email:</td>
      <td><form:input path="email" placeholder="${admin.email}" autocomplete="off" /></td>
    </tr>
    <tr>
      <td>Password:</td>
      <td><form:password path="passwordHash" placeholder="Inserisci nuova password" autocomplete="new-password" /></td>
    </tr>

    <tr>
      <td colspan="2" style="text-align: center;">
        <form:button>Salva</form:button>
      </td>
    </tr>

    <style>
      .role-button {
        display: inline-block;
        padding: 8px 16px;
        margin: 4px;
        border: 1px solid #aaa;
        border-radius: 4px;
        background-color: #f0f0f0;
        cursor: pointer;
      }

      .role-button input[type="radio"] {
        display: none;
      }

      .role-button.selected {
        background-color: #4CAF50;
        color: white;
        border-color: #4CAF50;
      }
    </style>

    <script>
      function selectRole(labelElement) {
        let labels = document.querySelectorAll('.role-button');
        labels.forEach(label => label.classList.remove('selected'));
        labelElement.classList.add('selected');
      }
    </script>


  </table>
</form:form>


<br>
<a href="<c:url value='/homepage'/>">Torna alla homepage</a>

</body>
</html>
