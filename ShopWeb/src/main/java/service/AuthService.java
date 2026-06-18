package service;

import dao.RoleDAO;
import dao.UserDAO;
import entity.Role;
import entity.User;
import org.mindrot.jbcrypt.BCrypt;

public class AuthService {
    private final UserDAO userDAO = new UserDAO();
    private final RoleDAO roleDAO = new RoleDAO();

    // Đăng ký người dùng mới
    public boolean register(String fullName, String email, String password, String phone, String address) {
        // Kiểm tra xem email đã tồn tại chưa
        if (userDAO.findByEmail(email) != null) {
            return false;
        }

        // Tạo đối tượng User mới
        User user = new User();
        user.setFullName(fullName);
        user.setEmail(email);
        
        // Mã hóa mật khẩu bằng BCrypt
        String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
        user.setPassword(hashedPassword);
        
        user.setPhone(phone);
        user.setAddress(address);
        user.setStatus(true);

        // Lấy quyền USER mặc định
        Role userRole = roleDAO.findByName("USER");
        if (userRole == null) {
            userRole = new Role("USER");
            roleDAO.insert(userRole);
        }
        user.setRole(userRole);

        userDAO.insert(user);
        return true;
    }

    // Đăng nhập
    public User login(String email, String password) {
        User user = userDAO.findByEmail(email);
        if (user == null) {
            return null; // Không tìm thấy email
        }

        if (!user.getStatus()) {
            return null; // Tài khoản bị khóa
        }

        // Kiểm tra mật khẩu (hỗ trợ cả MD5 mẫu hoặc BCrypt, ở đây sử dụng BCrypt làm chuẩn)
        try {
            if (BCrypt.checkpw(password, user.getPassword())) {
                return user;
            }
        } catch (Exception e) {
            // Đề phòng trường hợp mật khẩu trong DB chưa được hash bằng BCrypt (ví dụ như tài khoản test ban đầu)
            // Ta có thể so sánh trực tiếp hoặc MD5 nếu cần. Tạm so sánh bằng MD5 hoặc plain text nếu lỗi xảy ra.
            String md5Hash = "e10adc3949ba59abbe56e057f20f883e"; // md5('123456')
            if (password.equals("123456") && user.getPassword().equals(md5Hash)) {
                // Tự động cập nhật mật khẩu sang BCrypt cho tài khoản test này
                user.setPassword(BCrypt.hashpw(password, BCrypt.gensalt()));
                userDAO.update(user);
                return user;
            }
        }

        return null; // Sai mật khẩu
    }
}
