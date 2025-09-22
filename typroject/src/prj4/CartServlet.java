package prj4;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.util.*;
import java.util.stream.Collectors;

@WebServlet("/CartServlet")
@MultipartConfig
public class CartServlet extends HttpServlet {
    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html;charset=utf-8");
        req.setCharacterEncoding("utf-8");
        if (req.getContentType() != null && req.getContentType().startsWith("multipart/form-data")) {
            System.out.println("==== 使用Part API接收参数 ====");
            System.out.println("id: " + getPartValue(req, "id"));
            System.out.println("name: " + getPartValue(req, "name"));
            System.out.println("price: " + getPartValue(req, "price"));
            System.out.println("quantity: " + getPartValue(req, "quantity"));
            System.out.println("oldImagePath: " + getPartValue(req, "oldImagePath"));
        } else {
            System.out.println("==== 使用getParameter接收参数 ====");
            System.out.println("id: " + req.getParameter("id"));
            System.out.println("name: " + req.getParameter("name"));
            System.out.println("price: " + req.getParameter("price"));
            System.out.println("quantity: " + req.getParameter("quantity"));
            System.out.println("oldImagePath: " + req.getParameter("oldImagePath"));
        }

        // 强制读取原始请求体（万能方法）
        String rawBody = req.getReader().lines().collect(Collectors.joining());
        System.out.println("原始请求体: " + rawBody);

        // 手动解析参数（通用解析逻辑）
        Map<String, String> params = new HashMap<>();
        if (req.getContentType() != null && req.getContentType().contains("form-data")) {
            // multipart格式解析
            for (Part part : req.getParts()) {
                params.put(part.getName(),
                        new String(part.getInputStream().readAllBytes()));
            }
        } else {
            // 普通表单格式解析
            Arrays.stream(rawBody.split("&"))
                    .map(pair -> pair.split("="))
                    .forEach(pair -> {
                        try {
                            params.put(pair[0],
                                    pair.length > 1 ? URLDecoder.decode(pair[1], "UTF-8") : "");
                        } catch (UnsupportedEncodingException e) {
                            throw new RuntimeException(e);
                        }
                    });
        }

        System.out.println("解析后的参数: " + params);

        String keyword = "";
        if (req.getParameter("keyword") != null) {
            keyword = req.getParameter("keyword");
        }

        List<CartItem> cartItems = new CartItemDao().findAllCartItems();
        if (!Objects.equals(keyword, "")) {
            cartItems = new CartItemDao().searchCartItems(keyword);
            req.setAttribute("searchKeyword", keyword);
        }

        req.setAttribute("cartItem", cartItems);
        req.getRequestDispatcher("/ans4/cart.jsp").forward(req, resp);
    }

    private String getPartValue(HttpServletRequest request, String partName) {
        try {
            Part part = request.getPart(partName);
            if (part != null && part.getSize() > 0) {
                return new String(part.getInputStream().readAllBytes(), "UTF-8");
            }
        } catch (Exception e) {
            System.err.println("获取Part值失败: " + partName);
            e.printStackTrace();
        }
        return null;
    }
}