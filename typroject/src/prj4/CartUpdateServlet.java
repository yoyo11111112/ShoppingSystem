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

@WebServlet("/CartUpdateServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,       // 10MB
        maxRequestSize = 1024 * 1024 * 50)    // 50MB
public class CartUpdateServlet extends HttpServlet {
    private static final String UPLOAD_DIR = "uploads";

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        resp.setContentType("text/html;charset=utf-8");
        req.setCharacterEncoding("utf-8");

        try {
            // 1. 验证并获取参数
            String id = validateParameter(req, "id");
            String name = validateParameter(req, "name");
            String priceStr = validateParameter(req, "price");
            String quantityStr = validateParameter(req, "quantity");
            String oldImagePath = req.getParameter("oldImagePath"); // 可为空

            // 2. 转换数据类型
            double price = parseDouble(priceStr);
            int quantity = parseInt(quantityStr);

            // 3. 处理文件上传
            String imagePath = processImageUpload(req, oldImagePath);

            // 4. 更新数据库
            CartItemDao dao = new CartItemDao();
            int result = dao.UpdateCartItems(id, name, price, quantity, imagePath);

            // 5. 设置操作结果消息
            if (result > 0) {
                req.getSession().setAttribute("message", "商品更新成功");
            } else {
                req.getSession().setAttribute("error", "更新失败，请重试");
            }

        } catch (IllegalArgumentException e) {
            // 参数验证失败
            req.getSession().setAttribute("error", e.getMessage());
        } catch (Exception e) {
            // 其他异常
            e.printStackTrace();
            req.getSession().setAttribute("error", "系统错误: " + e.getMessage());
        } finally {
            // 6. 重定向回购物车页面
            resp.sendRedirect(req.getContextPath() + "/CartServlet");
        }
    }

    /**
     * 验证请求参数是否有效
     */
    private String validateParameter(HttpServletRequest req, String paramName)
            throws IllegalArgumentException {
        String value = req.getParameter(paramName);
        if (value == null || value.trim().isEmpty()) {
            throw new IllegalArgumentException("参数 '" + paramName + "' 不能为空");
        }
        return value.trim();
    }

    /**
     * 将字符串转换为double
     */
    private double parseDouble(String value) throws IllegalArgumentException {
        try {
            return Double.parseDouble(value);
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("价格必须是有效的数字");
        }
    }

    /**
     * 将字符串转换为int
     */
    private int parseInt(String value) throws IllegalArgumentException {
        try {
            return Integer.parseInt(value);
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("数量必须是有效的整数");
        }
    }

    /**
     * 处理图片上传逻辑
     */
    private String processImageUpload(HttpServletRequest req, String oldImagePath)
            throws IOException, ServletException {

        Part filePart = req.getPart("image");
        if (filePart == null || filePart.getSize() == 0) {
            return oldImagePath; // 没有上传新图片，返回旧路径
        }

        // 创建上传目录
        String appPath = req.getServletContext().getRealPath("");
        String uploadPath = appPath + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        // 生成唯一文件名
        String originalName = getFileName(filePart);
        if (originalName == null || originalName.isEmpty()) {
            return oldImagePath; // 文件名无效，返回旧路径
        }

        String fileExt = originalName.substring(originalName.lastIndexOf("."));
        String fileName = System.currentTimeMillis() + fileExt;

        // 保存新文件
        filePart.write(uploadPath + File.separator + fileName);

        // 删除旧图片（如果存在）
        if (oldImagePath != null && !oldImagePath.isEmpty()) {
            String oldFilePath = appPath + File.separator + oldImagePath;
            File oldFile = new File(oldFilePath);
            if (oldFile.exists()) {
                oldFile.delete();
            }
        }

        return UPLOAD_DIR + "/" + fileName;
    }

    /**
     * 从Part获取文件名
     */
    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        if (contentDisp == null) {
            return null;
        }

        String[] items = contentDisp.split(";");
        for (String s : items) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf("=") + 2, s.length() - 1);
            }
        }
        return null;
    }
}