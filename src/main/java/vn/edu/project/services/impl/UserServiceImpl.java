package vn.edu.project.services.impl;

import java.util.List;
import vn.edu.project.daos.IUserDao;
import vn.edu.project.daos.impl.UserDaoImpl;
import vn.edu.project.entities.User;
import vn.edu.project.services.IUserService;

public class UserServiceImpl implements IUserService {

    private IUserDao userDao = new UserDaoImpl();

    @Override
    public User findById(int id) {
        return userDao.findById(id);
    }

    @Override
    public User findByUsername(String username) {
        return userDao.findByUsername(username);
    }

    @Override
    public void update(User user) {
        userDao.update(user);
    }

    @Override
    public User updateProfile(int userId, String fullname, String phone, String imageFileName) {
        User user = userDao.findById(userId);
        if (user != null) {
            user.setFullname(fullname);
            user.setPhone(phone);
            if (imageFileName != null && !imageFileName.trim().isEmpty()) {
                user.setImages(imageFileName);
            }
            userDao.update(user);
            return user;
        }
        return null;
    }

    @Override
    public void insert(User user) {
        userDao.insert(user);
    }

    @Override
    public List<User> findAll() {
        return userDao.findAll();
    }
}
