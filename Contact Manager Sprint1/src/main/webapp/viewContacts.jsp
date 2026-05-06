<%@ page import="java.util.*, com.contact.Contact" %>

<html>
<body>

<h2>Contact List</h2>

<%
String msg = (String) request.getAttribute("msg");
if (msg != null) {
%>
<p style="color:green;"><%= msg %></p>
<%
}
%>

<table border="1">
<tr>
    <th>Name</th>
    <th>Phone</th>
    <th>Email</th>
    <th>Action</th>
</tr>

<%
ArrayList<Contact> contacts = (ArrayList<Contact>) request.getAttribute("contacts");

if (contacts != null) {
    for (int i = 0; i < contacts.size(); i++) {
        Contact c = contacts.get(i);
%>
<tr>
    <td><%= c.getName() %></td>
    <td><%= c.getPhone() %></td>
    <td><%= c.getEmail() %></td>
    <td>
        <a href="addContact.jsp?id=<%=i%>&name=<%=c.getName()%>&phone=<%=c.getPhone()%>&email=<%=c.getEmail()%>">Edit</a>
        |
        <a href="contact?action=delete&id=<%=i%>">Delete</a>
    </td>
</tr>
<%
    }
}
%>

</table>

<br>
<a href="addContact.jsp">Add New Contact</a>

</body>
</html>