<html>
<body>

<h2>Add / Edit Contact</h2>

<%
String error = (String) request.getAttribute("error");
if (error != null) {
%>
<p style="color:red;"><%= error %></p>
<%
}
%>

<form action="contact" method="post">

<input type="hidden" name="id" value="<%= request.getParameter("id") != null ? request.getParameter("id") : "" %>" />

Name:
<input type="text" name="name"
value="<%= request.getParameter("name") != null ? request.getParameter("name") : "" %>" /><br><br>

Phone:
<input type="text" name="phone"
value="<%= request.getParameter("phone") != null ? request.getParameter("phone") : "" %>" /><br><br>

Email:
<input type="email" name="email"
value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>" /><br><br>

<button type="submit">Save</button>

</form>

</body>
</html>