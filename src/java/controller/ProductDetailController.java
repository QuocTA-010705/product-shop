package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.entities.Accounts;
import model.entities.Products;
import model.entities.ViewHistory;
import model.services.ProductService;
import model.services.ViewHistoryService;

@WebServlet(name = "ProductDetailController", urlPatterns = {"/product_detail"})
public class ProductDetailController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        ProductService productService = new ProductService();
        ViewHistoryService historyService = new ViewHistoryService();

        Products product = productService.findById(id);

        request.setAttribute("product", product);

        /* ===== SAVE VIEW HISTORY ===== */
        Accounts acc = (Accounts) request.getSession().getAttribute("account");

        if (acc != null) {

            historyService.saveView(acc, product);

            List<ViewHistory> historyList = historyService.getRecentViews(acc.getAccount());

            List<Products> viewedProducts = new ArrayList<>();
            Set<String> seen = new HashSet<>();

            for (ViewHistory v : historyList) {

                Products p = v.getProductId();

                if (!p.getProductId().equals(id) && !seen.contains(p.getProductId())) {

                    viewedProducts.add(p);
                    seen.add(p.getProductId());
                }
            }

            request.setAttribute("viewedProducts", viewedProducts);
        }

        request.getRequestDispatcher("product_detail.jsp")
                .forward(request, response);
    }
}
