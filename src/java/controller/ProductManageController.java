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
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.jsp.PageContext;
import model.entities.Accounts;
import model.entities.Categories;
import model.entities.Products;
import model.services.CategoryService;
import model.services.ProductService;

/**
 *
 * @author DELL
 */
@WebServlet(name = "ProductManageController", urlPatterns = {"/admin/product_manage"})
public class ProductManageController extends HttpServlet {
    private final String VIEW_PATH = "/private_pages/product/";

    private static final ProductService Service = new ProductService();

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
            out.println("<title>Servlet ProductManageController</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ProductManageController at " + request.getContextPath() + "</h1>");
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
        String action = request.getParameter("action");
        if(action == null) action = "";

        switch (action) {
            case "add": {
                CategoryService service = new CategoryService();
                List<Categories> categoryList = service.getAll();
                request.setAttribute("categoryList", categoryList);
                request.getRequestDispatcher(VIEW_PATH +"add_new_product.jsp").forward(request, response);
                break;
            }
            case "update": {
                String id = request.getParameter("id");
                Products p = Service.findById(id);
                request.setAttribute("p", p);
                CategoryService service = new CategoryService();
                List<Categories> categoryList = service.getAll();
                request.setAttribute("categoryList", categoryList);
                request.getRequestDispatcher(VIEW_PATH +"update_product.jsp").forward(request, response);
                break;
            }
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

                Products p = readProductFromRequest(request);
                boolean ok = Service.create(p);
                if (ok) {
                    response.sendRedirect("list_products?addSuccess");
                    return;
                }
                request.setAttribute("err", "Create failed (maybe product already exists).");
                request.setAttribute("p", p);
                request.getRequestDispatcher( VIEW_PATH +"add_new_product.jsp").forward(request, response);
                break;
            }
            case "update": {
                Products p = readProductFromRequest(request);

                boolean ok = Service.update(p);
                if (ok) {
                    request.setAttribute("ms", "updateSuccess");
                    List<Products> productList = Service.getAll();
                    request.setAttribute("productList", productList);
                    CategoryService catService = new CategoryService();
                    List<Categories> categoryList = catService.getAll();
                    request.setAttribute("categoryList", categoryList);
                    request.getRequestDispatcher( VIEW_PATH +"list_products.jsp").forward(request, response);
                } else {
                    request.setAttribute("err", "Update product failed.");
                    request.setAttribute("p", Service.findById(p.getProductId())); // load lại
                    request.getRequestDispatcher(VIEW_PATH +"update_product.jsp").forward(request, response);
                }
                break;
            }
            case "delete": {
                
                String id = request.getParameter("id");
                if (id != null && !id.isEmpty()) {
                    Service.delete(id);
                }
               CategoryService catService = new CategoryService();
               List<Products> productList = Service.getAll();
                    request.setAttribute("productList", productList);
                    List<Categories> categoryList = catService.getAll();
                    request.setAttribute("categoryList", categoryList);
                    request.setAttribute("ms", "deleteSuccess");
                    request.getRequestDispatcher( VIEW_PATH +"list_products.jsp").forward(request, response);
                break;
            }
            default:
                throw new AssertionError();
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    private Products readProductFromRequest(HttpServletRequest request) {
        Products p = new Products();
        p.setProductId(request.getParameter("productId"));
        p.setProductName(request.getParameter("productName"));
        p.setProductImage(request.getParameter("productImage"));
        p.setBrief(request.getParameter("brief"));
        CategoryService service = new CategoryService();
        Integer typeId = Integer.parseInt(request.getParameter("typeId"));
        Categories ca = service.findById(typeId);
        p.setTypeId(ca);
        p.setUnit(request.getParameter("unit"));
        p.setPrice(Integer.parseInt(request.getParameter("price")));
        p.setDiscount(Integer.parseInt(request.getParameter("discount")));
        String postedDate = request.getParameter("postedDate");
        if (postedDate != null && !postedDate.isEmpty()) {
            try {
                Date d = new SimpleDateFormat("yyyy-MM-dd").parse(postedDate);
                p.setPostedDate(d);
            } catch (ParseException e) {
            }
        }
        HttpSession session = request.getSession();
        Accounts account = (Accounts) session.getAttribute("account");
        p.setAccount(account);
        return p;
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
