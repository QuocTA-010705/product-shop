package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.entities.*;
import model.services.*;

@WebServlet(name = "OrderController", urlPatterns = {"/order"})
public class OrderController extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            action = "cart";
        }

        switch (action) {

            case "single":
                checkoutSingle(request, response);
                break;

            case "cart":
                checkoutCart(request, response);
                break;

            case "place":
                placeOrder(request, response);
                break;

            default:
                checkoutCart(request, response);
        }

    }

    private void checkoutSingle(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Accounts acc = (Accounts) session.getAttribute("account");

        if (acc == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        String productId = request.getParameter("productId");
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        ProductService ps = new ProductService();

        Products product = ps.findById(productId);

        request.setAttribute("checkoutType", "single");
        request.setAttribute("product", product);
        request.setAttribute("quantity", quantity);

        request.getRequestDispatcher("checkout.jsp")
                .forward(request, response);

    }

    private void checkoutCart(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        Accounts acc = (Accounts) session.getAttribute("account");

        CartService cartService = new CartService();

        List<Cart> cartList
                = cartService.getCartByAccount(acc.getAccount());

        request.setAttribute("checkoutType", "cart");
        request.setAttribute("cartList", cartList);

        request.getRequestDispatcher("checkout.jsp")
                .forward(request, response);

    }

    private void placeOrder(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession();

        Accounts acc = (Accounts) session.getAttribute("account");

        String type = request.getParameter("checkoutType");

        String name = request.getParameter("receiver");
        String addr = request.getParameter("address");
        String phone = request.getParameter("phone");

        OrderService orderService = new OrderService();

        if ("single".equals(type)) {

            String productId = request.getParameter("productId");

            int quantity
                    = Integer.parseInt(request.getParameter("quantity"));

            ProductService ps = new ProductService();

            Products product = ps.findById(productId);

            orderService.createSingleOrder(
                    acc, product, quantity, name, addr, phone);

        } else {

            orderService.createCartOrder(
                    acc, name, addr, phone);

        }

        response.sendRedirect("order_success.jsp");

    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }

}
