package com.contact;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/contact")
public class ContactServlet extends HttpServlet {

    private ArrayList<Contact> contactList;

    public void init() {
        contactList = new ArrayList<>();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            if (id >= 0 && id < contactList.size()) {
                contactList.remove(id);
                request.setAttribute("msg", "Contact deleted successfully!");
            }
        }

        request.setAttribute("contacts", contactList);
        RequestDispatcher rd = request.getRequestDispatcher("viewContacts.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String id = request.getParameter("id");

        if (name.isEmpty() || phone.isEmpty() || email.isEmpty()) {
            request.setAttribute("error", "All fields are required!");
            request.getRequestDispatcher("addContact.jsp").forward(request, response);
            return;
        }

        if (id == null || id.equals("")) {
            contactList.add(new Contact(name, phone, email));
            request.setAttribute("msg", "Contact added successfully!");
        } else {
            int index = Integer.parseInt(id);
            contactList.set(index, new Contact(name, phone, email));
            request.setAttribute("msg", "Contact updated successfully!");
        }

        request.setAttribute("contacts", contactList);
        request.getRequestDispatcher("viewContacts.jsp").forward(request, response);
    }
}