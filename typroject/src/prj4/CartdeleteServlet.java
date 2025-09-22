package prj4;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/CartdeleteServlet")
public class CartdeleteServlet extends HttpServlet {
    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html;charset=utf-8");
        req.setCharacterEncoding("utf-8");

        String id = req.getParameter("id");
        CartItemDao dao = new CartItemDao();
        int result = dao.DelectCartItems(id);

        if (result > 0) {
            req.getSession().setAttribute("message", "商品删除成功");
        } else {
            req.getSession().setAttribute("error", "删除失败，请重试");
        }

        resp.sendRedirect(req.getContextPath() + "/CartServlet");
    }
}