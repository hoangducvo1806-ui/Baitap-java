package vn.edu.project.daos;

import java.util.List;
import vn.edu.project.entities.User;

public interface IUserDao {
    User findById(int id);
    User findByUsername(String username);
    void insert(User user);
    void update(User user);
    List<User> findAll();
}
