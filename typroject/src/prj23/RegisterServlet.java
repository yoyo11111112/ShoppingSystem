package prj23;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        // 确保在这里初始化userDAO
        this.userDAO = new UserDAO();
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("驱动加载成功！");
        } catch (ClassNotFoundException e) {
            throw new ServletException("无法加载MySQL驱动", e);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/ans2/register.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("[DEBUG] 开始处理注册请求");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String gender = request.getParameter("gender");
        String city = request.getParameter("city");

        System.out.println("[DEBUG] 收到参数 - email:" + email +
                " password:" + password +
                " gender:" + gender +
                " city:" + city);

        try {
            System.out.println("[DEBUG] 检查邮箱是否存在...");
            boolean emailExists = userDAO.isEmailExists(email);
            System.out.println("[DEBUG] 邮箱存在? " + emailExists);

            if (emailExists) {
                System.out.println("[DEBUG] 邮箱已存在，跳转到失败页面");
                response.sendRedirect(request.getContextPath() + "/ans2/registerFailure.jsp?email=" + email);
                return;
            }

            System.out.println("[DEBUG] 准备创建用户对象...");
            User user = new User(email, password, gender, city);

            System.out.println("[DEBUG] 尝试插入用户...");
            boolean insertSuccess = userDAO.insertUser(user);
            System.out.println("[DEBUG] 插入结果: " + insertSuccess);

            if (insertSuccess) {
                System.out.println("[DEBUG] 注册成功，跳转到成功页面");
                response.sendRedirect(request.getContextPath() + "/ans2/registerSuccess.jsp?email=" + email +
                        "&gender=" + gender + "&city=" + city);
            } else {
                System.out.println("[DEBUG] 数据库插入失败");
                response.sendRedirect(request.getContextPath() + "/ans2/registerFailure.jsp?error=database");
            }
        } catch (SQLException e) {
            System.err.println("[ERROR] 数据库异常: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/ans2/registerFailure.jsp?error=system&message=" + e.getMessage());
        }

    }
}