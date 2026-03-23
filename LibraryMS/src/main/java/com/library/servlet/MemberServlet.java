package com.library.servlet;

import com.library.dao.MemberDao;
import com.library.model.Member;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/members")
public class MemberServlet extends HttpServlet {
    private MemberDao memberDao;

    public void init() {
        memberDao = new MemberDao();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "new":
                showNewForm(request, response);
                break;
            case "insert":
                insertMember(request, response);
                break;
            case "delete":
                deleteMember(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "update":
                updateMember(request, response);
                break;
            default:
                listMembers(request, response);
                break;
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private void listMembers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Member> listMember = memberDao.getAllMembers();
        request.setAttribute("listMember", listMember);
        request.getRequestDispatcher("members.jsp").forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("member-form.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Member existingMember = memberDao.getMember(id);
        request.setAttribute("member", existingMember);
        request.getRequestDispatcher("member-form.jsp").forward(request, response);
    }

    private void insertMember(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        Member newMember = new Member(name, email, phone, address);
        memberDao.saveMember(newMember);
        response.sendRedirect("members");
    }

    private void updateMember(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        Member member = memberDao.getMember(id);
        member.setName(name);
        member.setEmail(email);
        member.setPhone(phone);
        member.setAddress(address);

        memberDao.updateMember(member);
        response.sendRedirect("members");
    }

    private void deleteMember(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        memberDao.deleteMember(id);
        response.sendRedirect("members");
    }
}
