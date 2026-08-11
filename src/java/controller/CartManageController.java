package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.entities.Accounts;
import model.entities.Cart;
import model.entities.Products;
import model.services.CartService;
import model.services.ProductService;

@WebServlet(name = "CartManageController", urlPatterns = {"/cart"})
public class CartManageController extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            action = "list";
        }

        switch (action) {

            case "list":
                showCart(request, response);
                break;

            case "add":
                addToCart(request, response);
                break;

            case "update":
                updateCart(request, response);
                break;

            case "remove":
                removeCart(request, response);
                break;

            default:
                showCart(request, response);
        }
    }

    private void showCart(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Accounts acc = (Accounts) session.getAttribute("account");

        if (acc == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        CartService cartService = new CartService();

        List<Cart> cartList
                = cartService.getCartByAccount(acc.getAccount());

        request.setAttribute("cartList", cartList);

        request.getRequestDispatcher("cart.jsp")
                .forward(request, response);
    }

    private void updateCart(HttpServletRequest request,
            HttpServletResponse response) throws IOException {

        int cartId = Integer.parseInt(request.getParameter("cartId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        CartService cartService = new CartService();

        cartService.updateQuantity(cartId, quantity);

        response.sendRedirect(request.getContextPath() + "/cart?action=list");
    }

    private void removeCart(HttpServletRequest request,
            HttpServletResponse response) throws IOException {

        int cartId = Integer.parseInt(request.getParameter("cartId"));

        CartService cartService = new CartService();

        cartService.removeCart(cartId);

        response.sendRedirect(request.getContextPath() + "/cart?action=list");
    }

    private void addToCart(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        String productId = request.getParameter("productId");
        String quantityRaw = request.getParameter("quantity");

        int quantity = 1;

        if (quantityRaw != null && !quantityRaw.isEmpty()) {
            quantity = Integer.parseInt(quantityRaw);
        }

        HttpSession session = request.getSession();
        Accounts acc = (Accounts) session.getAttribute("account");

        if (acc == null) {
            response.sendRedirect("login.jsp?ms=unCart");
            return;
        }

        ProductService productService = new ProductService();
        Products product = productService.findById(productId);

        CartService cartService = new CartService();
        cartService.addToCart(acc, product, quantity);

        response.sendRedirect(
                request.getContextPath() + "/product_detail?id=" + productId);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}
