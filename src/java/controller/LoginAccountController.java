package controller;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.entities.Accounts;
import model.services.AccountService;

/**
 *
 * @author DELL
 */
@WebServlet(urlPatterns = {"/login"})
public class LoginAccountController extends HttpServlet {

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
        try ( PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet LoginAccountController</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet LoginAccountController at " + request.getContextPath() + "</h1>");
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
            throws ServletException, IOException {
        processRequest(request, response);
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
        String user = request.getParameter("userName");
        String pass = request.getParameter("pass");
        HttpSession session = request.getSession();

        long currentTime = System.currentTimeMillis();
        long lockTime = (Long) session.getAttribute("lockTime");
        int failedCount = (int) session.getAttribute("failedCount");
        if (failedCount >= 3) {
            if (currentTime - lockTime < 10 * 60 * 1000) {
                long leftTime = (10 * 60 * 1000 - (currentTime - lockTime))/(60*1000);
                request.setAttribute("error", "Tài khoản của bạn tạm thời bị khóa vui lòng thử lại sau " + leftTime + " phút!");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            } else {
                session.setAttribute("failedCount", 0);
            }
        }
        AccountService service = new AccountService();
        Accounts account = service.login(user, pass);

        if (account != null) {
            if (account.getIsUse() == false) {
                request.setAttribute("err", "Your account is inactive, please contact to admin for unlocking!");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }
            session.setAttribute("account", account);
            session.setAttribute("failedCount", 0);
            if (account.getRoleInSystem() == 0) {
                response.sendRedirect(request.getContextPath() + "/home?ms=login");
            } else {
                response.sendRedirect("loginOption.jsp");
            }
        } else {
            failedCount++;
            session.setAttribute("failedCount", failedCount);
            if (failedCount == 3) {
                session.setAttribute("lockTime", System.currentTimeMillis());
                request.setAttribute("error", "Sai quá 3 lần. Bạn bị khóa 10 phút!");
            } else {
                request.setAttribute("error", "Sai mật khẩu! Còn " + (3 - failedCount) + " lần thử.");
            }
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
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
