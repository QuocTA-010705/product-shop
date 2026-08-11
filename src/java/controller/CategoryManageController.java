/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.entities.Accounts;
import model.entities.Categories;
import model.services.CategoryService;

/**
 *
 * @author DELL
 */
@WebServlet(name = "CategoryManageController", urlPatterns = {"/admin/category_manage"})
public class CategoryManageController extends HttpServlet {
    private final String VIEW_PATH = "/private_pages/category/";
    private final CategoryService service = new CategoryService();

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
            out.println("<title>Servlet CategoryManageController</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet CategoryManageController at " + request.getContextPath() + "</h1>");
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
        
        String action = request.getParameter("action");

        if (action == null) {
            action = "add";
        }

        switch (action) {
            case "add":
                request.getRequestDispatcher(VIEW_PATH + "add_new_category.jsp").forward(request, response);
                break;
            case "update":
                Integer id = Integer.parseInt(request.getParameter("id"));
                Categories ca = service.findById(id);
                request.setAttribute("ca", ca);
                request.getRequestDispatcher( VIEW_PATH + "update_category.jsp").forward(request, response);
                break;
            default:
                throw new AssertionError();
        }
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
       
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

        String action = request.getParameter("action");

        if (action == null) {
            action = "";
        }

        switch (action) {
            case "add": {
                Categories ca = readCategoryFromRequest(request, true);

                boolean ok = service.create(ca);

                if (ok) {
                    response.sendRedirect("list_categories?ms=add_success");
                } else {
                    request.setAttribute("err", "Create failed (maybe category already exists).");
                    request.getRequestDispatcher(VIEW_PATH + "add_new_category.jsp").forward(request, response);
                }
                break;
            }
            case "update": {
                Categories ca = readCategoryFromRequest(request, false);

                boolean ok = service.update(ca);
                if (ok) {
                    response.sendRedirect("list_categories?ms=update_success");
                } else {
                    request.setAttribute("err", "Updated unsuccessfully!");
                    request.setAttribute("ca", ca);
                    request.getRequestDispatcher(VIEW_PATH + "update_category.jsp").forward(request, response);
                }
                break;
            }
            case "delete": {
                
                Integer id = Integer.parseInt(request.getParameter("id"));
                long count = service.countProductByCategory(id);
                if (count > 0) {
                    request.setAttribute("err", "Cannot delete because category has products");
                    List<Categories> categoryList = service.getAll();
                    request.setAttribute("categoryList", categoryList);
                    request.getRequestDispatcher(VIEW_PATH + "list_categories.jsp").forward(request, response);
                    return;
                }
                boolean ok = service.delete(id);
                if (ok) {
                    request.setAttribute("ms", "You deleted successfully!");
                    List<Categories> categoryList = service.getAll();
                    request.setAttribute("categoryList", categoryList);
                    request.getRequestDispatcher(VIEW_PATH +"list_categories.jsp").forward(request, response);
                } else {
                    request.setAttribute("err", "Deleted fail!");
                    response.sendRedirect("list_categories");
                }
                break;
            }

            default:
                throw new AssertionError();
        }
    }

    private Categories readCategoryFromRequest(HttpServletRequest request, boolean isCreate) {
        Categories ca = new Categories();
        if (!isCreate) {
            String idRaw = request.getParameter("id");
            if (idRaw != null) {
                ca.setTypeId(Integer.parseInt(idRaw));
            }
        }
        ca.setCategoryName(request.getParameter("categoryName"));
        ca.setMemo(request.getParameter("memo"));
        return ca;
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
