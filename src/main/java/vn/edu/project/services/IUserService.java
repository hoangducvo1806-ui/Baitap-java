package vn.edu.project.services;

import java.util.List;
import vn.edu.project.entities.User;

public interface IUserService {
    User findById(int id);
    User findByUsername(String username);
    void update(User user);
    User updateProfile(int userId, String fullname, String phone, String imageFileName);
    void insert(User user);
    List<User> findAll();
}
