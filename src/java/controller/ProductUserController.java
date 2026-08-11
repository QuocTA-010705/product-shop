package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.entities.Products;
import model.services.ProductService;

@WebServlet(name = "ProductUserController", urlPatterns = {"/products"})
public class ProductUserController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ProductService service = new ProductService();

        String action = request.getParameter("action");
        if (action == null) {
            action = "";
        }

        String keyword = request.getParameter("keyword");

        /* FILTER PARAM */
        String minPrice = request.getParameter("minPrice");
        String maxPrice = request.getParameter("maxPrice");
        String discount = request.getParameter("discount");
        String sortPrice = request.getParameter("sortPrice");

        List<Products> productList;

        /* SEARCH (GIỮ NGUYÊN) */
        if ("search".equals(action)) {

            productList = service.searchList(keyword);

            request.setAttribute("keyword", keyword);

        } else {

            /* FILTER */
            if ((minPrice != null && !minPrice.isEmpty())
                    || (maxPrice != null && !maxPrice.isEmpty())
                    || discount != null
                    || (sortPrice != null && !sortPrice.isEmpty())) {

                productList = service.filterProducts(
                        minPrice,
                        maxPrice,
                        discount,
                        sortPrice
                );

            } else {

                productList = service.getAll();

            }

        }

        request.setAttribute("productList", productList);

        request.getRequestDispatcher("list_products_user.jsp")
                .forward(request, response);

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

}
