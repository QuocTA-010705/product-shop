/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.entities.Accounts;
import model.entities.Categories;
import model.entities.Products;
import model.services.CategoryService;
import model.services.ProductService;

/**
 *
 * @author DELL
 */
@WebServlet(name = "ListProductController", urlPatterns = {"/admin/list_products"})
public class ListProductController extends  HttpServlet{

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
       
        String VIEW_PATH = "/private_pages/product/";
       
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        CategoryService catService = new CategoryService();
        List<Categories> categoryList = catService.getAll();

        if (action == null) {
            action = "";
        }
        ProductService service = new ProductService();

        if (action.equals("search")) {
            String searchValue = request.getParameter("searchValue");
            List<Products> searchList = service.searchList(searchValue);
            request.setAttribute("productList", searchList);
            request.setAttribute("categoryList", categoryList);
            request.setAttribute("searchValue", searchValue);
            request.getRequestDispatcher( VIEW_PATH + "list_products.jsp").forward(request, response);
            return;
        }
        if (action.equals("filter")) {
            String typeRaw = request.getParameter("typeId");
            if (typeRaw == null || typeRaw.isEmpty()) {
                List<Products> productList = service.getAll();
                request.setAttribute("productList", productList);
                request.setAttribute("categoryList", categoryList);
                request.getRequestDispatcher( VIEW_PATH +"list_products.jsp").forward(request, response);
                return;
            }
            Integer typeId = Integer.parseInt(typeRaw);
            List<Products> filterList = service.findByCategory(typeId);
            request.setAttribute("productList", filterList);
            request.setAttribute("categoryList", categoryList);
            request.getRequestDispatcher(VIEW_PATH + "list_products.jsp").forward(request, response);
            return;
        }

        List<Products> productList = service.getAll();
        request.setAttribute("productList", productList);
        request.setAttribute("categoryList", categoryList);
        request.getRequestDispatcher( VIEW_PATH +"list_products.jsp").forward(request, response);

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
        processRequest(request, response);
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
