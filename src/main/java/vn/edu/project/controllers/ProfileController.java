package vn.edu.project.controllers;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.UUID;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import vn.edu.project.constants.Constant;
import vn.edu.project.entities.User;
import vn.edu.project.services.IUserService;
import vn.edu.project.services.impl.UserServiceImpl;

@WebServlet(urlPatterns = {"/profile", "/profile/update"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
    maxFileSize = 1024 * 1024 * 10,       // 10MB
    maxRequestSize = 1024 * 1024 * 50     // 50MB
)
public class ProfileController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IUserService userService = new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute(Constant.SESSION_ACCOUNT);

        // Nếu chưa có tài khoản trong session, tự động khởi tạo/lấy tài khoản mẫu để test
        if (currentUser == null) {
            currentUser = userService.findByUsername("hoangduc");
            if (currentUser == null) {
                // Tạo user demo đầu tiên nếu DB trống
                currentUser = new User("hoangduc", "123456", "hoangduc@example.com", "Lê Hoàng Đức", "0912345678", null);
                userService.insert(currentUser);
            }
            session.setAttribute(Constant.SESSION_ACCOUNT, currentUser);
        } else {
            // Luôn đồng bộ dữ liệu mới nhất từ CSDL
            currentUser = userService.findById(currentUser.getId());
            session.setAttribute(Constant.SESSION_ACCOUNT, currentUser);
        }

        request.setAttribute("user", currentUser);
        request.getRequestDispatcher("/WEB-INF/views/web/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute(Constant.SESSION_ACCOUNT);

        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/profile");
            return;
        }

        try {
            String fullname = request.getParameter("fullname");
            String phone = request.getParameter("phone");

            // Xử lý multipart file upload cho trường 'images'
            Part filePart = request.getPart("images");
            String fileName = null;

            if (filePart != null && filePart.getSize() > 0) {
                String submittedFileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                if (submittedFileName != null && !submittedFileName.trim().isEmpty()) {
                    // Lấy phần mở rộng của file (.jpg, .png, .jpeg,...)
                    String extension = "";
                    int dotIdx = submittedFileName.lastIndexOf(".");
                    if (dotIdx > 0) {
                        extension = submittedFileName.substring(dotIdx);
                    }

                    // Đặt tên file duy nhất tránh trùng lặp
                    fileName = System.currentTimeMillis() + "_" + UUID.randomUUID().toString().substring(0, 8) + extension;

                    // Đảm bảo thư mục upload tồn tại trên ổ đĩa
                    File uploadDir = new File(Constant.UPLOAD_DIRECTORY);
                    if (!uploadDir.exists()) {
                        uploadDir.mkdirs();
                    }

                    // Lưu file vào thư mục UPLOAD_DIRECTORY
                    String filePath = Constant.UPLOAD_DIRECTORY + File.separator + fileName;
                    filePart.write(filePath);
                }
            }

            // Cập nhật thông tin người dùng
            currentUser.setFullname(fullname);
            currentUser.setPhone(phone);
            
            // Nếu có upload ảnh mới thì cập nhật tên file mới, ngược lại giữ nguyên ảnh cũ
            if (fileName != null) {
                currentUser.setImages(fileName);
            }

            // Lưu thay đổi vào CSDL bằng JPA
            userService.update(currentUser);

            // Cập nhật lại session để thanh điều hướng / avatar hiển thị dữ liệu mới nhất
            session.setAttribute(Constant.SESSION_ACCOUNT, currentUser);
            session.setAttribute("successMsg", "Cập nhật thông tin Profile thành công!");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Cập nhật thất bại: " + e.getMessage());
        }

        // Redirect về trang profile (Post/Redirect/Get pattern để tránh resubmit form)
        response.sendRedirect(request.getContextPath() + "/profile");
    }
}
