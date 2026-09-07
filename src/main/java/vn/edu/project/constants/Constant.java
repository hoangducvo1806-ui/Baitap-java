package vn.edu.project.constants;

import java.io.File;

public class Constant {
    public static final String SESSION_ACCOUNT = "account";
    
    // Thư mục lưu trữ file upload trên ổ đĩa máy tính (tránh bị mất khi Tomcat redeploy)
    public static final String UPLOAD_DIRECTORY = "C:" + File.separator + "uploads";
    
    // Tên ảnh đại diện mặc định nếu user chưa có ảnh
    public static final String DEFAULT_AVATAR = "default-avatar.png";
}
