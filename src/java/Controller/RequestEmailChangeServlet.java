/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import DAO.PendingEmailChangeDAO;
import DAO.UserDAO;
import Model.EmailUtil;
import Model.User;
import jakarta.mail.MessagingException;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.UnsupportedEncodingException;
import java.time.LocalDateTime;
import java.sql.Timestamp;
import java.util.UUID;
import org.mindrot.jbcrypt.BCrypt;
/**
 *
 * @author PC
 */
@WebServlet(name = "RequestEmailChangeServlet", urlPatterns = {"/RequestEmailChangeServlet"})
public class RequestEmailChangeServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet RequestEmailChangeServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet RequestEmailChangeServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, UnsupportedEncodingException {
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        String newEmail = request.getParameter("newEmail").trim();
        String currentPassword = request.getParameter("currentPassword").trim();
        if (!newEmail.toLowerCase().matches("^[\\w.+\\-]+@gmail\\.com$")) {
            request.setAttribute("emailError", "Email phải có định dạng @gmail.com");
            request.getRequestDispatcher("edit_profile.jsp").forward(request, response);
            return;
        }

        User user = UserDAO.getUserByusername(username);
        if (user == null) {
            request.setAttribute("emailError", "Không tìm thấy người dùng.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        if (user.getPassword() == null || user.getPassword().isEmpty() || !BCrypt.checkpw(currentPassword, user.getPassword())) {
            request.setAttribute("emailError", "Mật khẩu không đúng hoặc tài khoản chưa có mật khẩu.");
            request.getRequestDispatcher("edit_profile.jsp").forward(request, response);
            return;
        }

        String token = UUID.randomUUID().toString();
        Timestamp expiresAt = Timestamp.valueOf(LocalDateTime.now().plusMinutes(15));

        PendingEmailChangeDAO dao = new PendingEmailChangeDAO();
        dao.savePendingEmailChange(username, newEmail, token, expiresAt);

        String confirmLink = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort()
                   + request.getContextPath() + "/ConfirmEmailChangeServlet?token=" + token;
        String content = "<p>Bạn đã yêu cầu đổi email.</p>"
                + "<p>Vui lòng xác nhận bằng cách nhấn vào liên kết sau trong vòng 15 phút:</p>"
                + "<a href=\"" + confirmLink + "\">Xác nhận đổi email</a>";

        try {
            EmailUtil.sendEmail(user.getEmail(), "Xác nhận đổi email", content);
            session.setAttribute("emailMessage", "Đã gửi email xác nhận đến địa chỉ hiện tại.");
             
        } catch (MessagingException e) {
            request.setAttribute("emailError", "Gửi email thất bại: " + e.getMessage());
        }
        response.sendRedirect("ProfileServlet");
       
    }
    

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
