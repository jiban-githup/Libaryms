package com.library.servlet;

import com.library.dao.BookDao;
import com.library.dao.MemberDao;
import com.library.dao.BorrowRecordDao;
import com.library.model.Book;
import com.library.model.Member;
import com.library.model.BorrowRecord;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.sql.Timestamp;
import java.util.List;

@WebServlet("/borrows")
public class BorrowServlet extends HttpServlet {
    private BookDao bookDao;
    private MemberDao memberDao;
    private BorrowRecordDao borrowDao;

    public void init() {
        bookDao = new BookDao();
        memberDao = new MemberDao();
        borrowDao = new BorrowRecordDao();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "new":
                showIssueForm(request, response);
                break;
            case "issue":
                issueBook(request, response);
                break;
            case "return":
                returnBook(request, response);
                break;
            default:
                listRecords(request, response);
                break;
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private void listRecords(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<BorrowRecord> listRecords = borrowDao.getAllBorrowRecords();
        request.setAttribute("listRecords", listRecords);
        request.getRequestDispatcher("borrows.jsp").forward(request, response);
    }

    private void showIssueForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Book> books = bookDao.getAllBooks();
        List<Member> members = memberDao.getAllMembers();
        request.setAttribute("books", books);
        request.setAttribute("members", members);
        request.getRequestDispatcher("borrow-form.jsp").forward(request, response);
    }

    private void issueBook(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int bookId = Integer.parseInt(request.getParameter("bookId"));
        int memberId = Integer.parseInt(request.getParameter("memberId"));
        Date dueDate = Date.valueOf(request.getParameter("dueDate"));

        Book book = bookDao.getBook(bookId);
        Member member = memberDao.getMember(memberId);

        if (book != null && member != null && book.getAvailable() > 0) {
            BorrowRecord record = new BorrowRecord(book, member, dueDate, "ISSUED");
            borrowDao.saveBorrowRecord(record);

            book.setAvailable(book.getAvailable() - 1);
            bookDao.updateBook(book);
        }

        response.sendRedirect("borrows");
    }

    private void returnBook(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        BorrowRecord record = borrowDao.getBorrowRecord(id);

        if (record != null && record.getStatus().equals("ISSUED")) {
            record.setStatus("RETURNED");
            record.setReturnDate(new Timestamp(System.currentTimeMillis()));
            borrowDao.updateBorrowRecord(record);

            Book book = record.getBook();
            book.setAvailable(book.getAvailable() + 1);
            bookDao.updateBook(book);
        }

        response.sendRedirect("borrows");
    }
}
