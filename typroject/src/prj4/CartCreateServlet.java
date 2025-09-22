package prj4;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/CartCreateServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,       // 10MB
        maxRequestSize = 1024 * 1024 * 50)    // 50MB
public class CartCreateServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "uploads";

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html;charset=utf-8");
        req.setCharacterEncoding("utf-8");

        String name = req.getParameter("name");
        String price = req.getParameter("price");
        String quantity = req.getParameter("quantity");

        // 处理文件上传
        String fileName = null;
        Part filePart = req.getPart("image");

        if (filePart != null && filePart.getSize() > 0) {
            // 创建存储目录
            String appPath = req.getServletContext().getRealPath("");
            String uploadPath = appPath + File.separator + UPLOAD_DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            // 获取原始文件名并生成唯一文件名
            String originalName = getFileName(filePart);
            if (originalName != null && !originalName.isEmpty()) {
                String fileExt = originalName.substring(originalName.lastIndexOf("."));
                fileName = System.currentTimeMillis() + fileExt;

                // 保存文件
                filePart.write(uploadPath + File.separator + fileName);
            }
        }

        CartItemDao dao = new CartItemDao();
        try {
            // 传递图片路径到DAO
            int result = dao.CreateCartItemDao(name, price, quantity,
                    fileName != null ? UPLOAD_DIR + "/" + fileName : null);

            if (result > 0) {
                req.getSession().setAttribute("message", "商品添加成功");
            } else {
                req.getSession().setAttribute("error", "添加失败，请重试");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            req.getSession().setAttribute("error", "添加失败: " + e.getMessage());
        } finally {
            resp.sendRedirect(req.getContextPath() + "/CartServlet");
        }
    }

    // 从Part获取文件名
    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] items = contentDisp.split(";");
        for (String s : items) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf("=") + 2, s.length() - 1);
            }
        }
        return "";
    }
}