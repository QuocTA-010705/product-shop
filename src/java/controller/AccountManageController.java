/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;


import java.io.IOException;
import java.io.PrintWriter;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.entities.Accounts;
import model.services.AccountService;

/**
 *
 * @author DELL
 */
@WebServlet(name = "AccountManageController", urlPatterns = {"/admin/account_manage"})
public class AccountManageController extends HttpServlet {
    private final String VIEW_PATH = "/private_pages/account/";
    private final AccountService service = new AccountService();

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
            out.println("<title>Servlet AccountManageController</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AccountManageController at " + request.getContextPath() + "</h1>");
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
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
         
        
        String action = request.getParameter("action");
        if (action == null) {
            action = "add";
        }

        switch (action) {
            case "add":
                request.getRequestDispatcher( VIEW_PATH +"add_new_account.jsp").forward(request, response);
                break;
            case "update":
                String id = request.getParameter("id");
                Accounts acc = service.findById(id);
                request.setAttribute("acc", acc);
                request.getRequestDispatcher( VIEW_PATH +"update_account.jsp").forward(request, response);
                break;
                
            default:
                response.sendRedirect("list_accounts");
        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        String action = request.getParameter("action");
        if (action == null) {
            action = "";
        }

        switch (action) {
            case "add": {
                Accounts acc = readAccountFromRequest(request, true);

                if (acc.getAccount() == null || acc.getAccount().trim().isEmpty()
                        || acc.getPass() == null || acc.getPass().trim().isEmpty()
                        || acc.getFirstName() == null || acc.getFirstName().trim().isEmpty()) {

                    request.setAttribute("err", "Account, Password, First name are required.");
                    request.setAttribute("form", acc); // để fill lại form
                    request.getRequestDispatcher( VIEW_PATH + "add_new_account.jsp").forward(request, response);
                    return;
                }
                boolean ok = service.create(acc);
                if (ok) {
                    response.sendRedirect("list_accounts?ms=add_success");
                } else {
                    request.setAttribute("err", "Create failed (maybe account already exists).");
                    request.setAttribute("form", acc);
                    request.getRequestDispatcher("/private_pages/account/add_new_account.jsp").forward(request, response);
                }
                break;
            }
            case "update": {
                Accounts acc = readAccountFromRequest(request, false);

                if (acc.getAccount() == null || acc.getAccount().trim().isEmpty()) {
                    response.sendRedirect("admin/list_accounts");
                    return;
                }
                boolean ok = service.update(acc);
                if (ok) {
                    
                    response.sendRedirect("list_accounts?ms=update_success");
                } else {
                    request.setAttribute("err", "Update failed.");
                    request.setAttribute("acc", service.findById(acc.getAccount())); // load lại
                    request.getRequestDispatcher( VIEW_PATH + "/update_account.jsp").forward(request, response);
                }
                break;
            }
            case "delete": {
                String id = request.getParameter("id");
                if (id != null && !id.isEmpty()) {
                    service.delete(id);
                }
                response.sendRedirect("list_accounts?ms=delete_success");
                break;
            }

            case "toggle": {
                String id = request.getParameter("id");
                if (id != null && !id.isEmpty()) {
                    service.toggleActive(id);
                }
                response.sendRedirect("list_accounts");
                break;
            }
            default:
                response.sendRedirect("list_accounts");
        }
    }

    private Accounts readAccountFromRequest(HttpServletRequest request, boolean isCreate) {
        Accounts a = new Accounts();

        a.setAccount(request.getParameter("account"));
        a.setPass(request.getParameter("pass"));

        a.setLastName(request.getParameter("lastName"));
        a.setFirstName(request.getParameter("firstName"));
        a.setPhone(request.getParameter("phone"));
        String gender = request.getParameter("gender"); // "true"/"false"
        if (gender != null && !gender.isEmpty()) {
            a.setGender(Boolean.valueOf(gender));
        }
        String bd = request.getParameter("birthday");
        if (bd != null && !bd.isEmpty()) {
            try {
                Date d = new SimpleDateFormat("yyyy-MM-dd").parse(bd);
                a.setBirthday(d);
            } catch (ParseException e) {
            }
        }

        String role = request.getParameter("roleInSystem");
        a.setRoleInSystem(Integer.valueOf(role));

        a.setIsUse(request.getParameter("isUse") != null);

        return a;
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
