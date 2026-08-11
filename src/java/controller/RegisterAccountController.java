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
@WebServlet(name="RegisterAccountController", urlPatterns={"/register"})
public class RegisterAccountController extends HttpServlet {
   
    /** 
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code> methods.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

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
        a.setIsUse(true);
        a.setRoleInSystem(0);
        AccountService service = new AccountService();
        Accounts duplicate = service.findById(a.getAccount());
        if(duplicate!=null){
            request.setAttribute("err", "Username already exists");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        service.create(a);
        
        response.sendRedirect("login.jsp");
    } 

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /** 
     * Handles the HTTP <code>GET</code> method.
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
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        processRequest(request, response);
    }

    /** 
     * Returns a short description of the servlet.
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
