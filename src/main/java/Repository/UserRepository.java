package Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

import Model.UsersBean;

public class UserRepository {

    // CHECK DUPLICATE USERNAME
    public boolean isUsernameTaken(String username) {
        boolean taken = false;
        Connection con = DBConnection.getConnection();
        String sql = "SELECT 1 FROM users WHERE username = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                taken = true;
            }
        } catch (SQLException e) {
            System.out.println("isUsernameTaken error: " + e.getMessage());
        }
        return taken;
    }

    // CHECK DUPLICATE USERNAME FOR UPDATE (exclude current user)
    public boolean isUsernameTakenByOther(String username, int currentUserId) {
        boolean taken = false;
        Connection con = DBConnection.getConnection();
        String sql = "SELECT 1 FROM users WHERE username = ? AND user_id <> ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setInt(2, currentUserId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                taken = true;
            }
        } catch (SQLException e) {
            System.out.println("isUsernameTakenByOther error: " + e.getMessage());
        }
        return taken;
    }

    // REGISTER USER
    public int registerUser(UsersBean obj) {
        int user = 0;
        Connection con = DBConnection.getConnection();

        String sql = "INSERT INTO users "
                   + "(role_id, profile, username, email, password, first_name, last_name, create_at, is_ban, is_deactivate) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, NOW(), ?, ?)";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, obj.getRoleId());

            if (obj.getProfile() != null) {
                ps.setBytes(2, obj.getProfile());
            } else {
                ps.setNull(2, Types.BLOB);
            }

            ps.setString(3, obj.getUsername());
            ps.setString(4, obj.getEmail());
            ps.setString(5, obj.getPassword());
            ps.setString(6, obj.getFirstName());
            ps.setString(7, obj.getLastName());
            ps.setBoolean(8, obj.isBan());
            ps.setBoolean(9, obj.isDeactivate()); // default should be false (0)

            user = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Register User error :" + e.getMessage());
        }

        return user;
    }

    // UPDATE USER PROFILE (for admin editing themself)
    public int updateUserProfile(UsersBean obj) {
        int row = 0;
        Connection con = DBConnection.getConnection();

        String sql = "UPDATE users SET "
                   + "profile = ?, "
                   + "username = ?, "
                   + "email = ?, "
                   + "password = ?, "
                   + "first_name = ?, "
                   + "last_name = ? "
                   + "WHERE user_id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            if (obj.getProfile() != null) {
                ps.setBytes(1, obj.getProfile());
            } else {
                ps.setNull(1, Types.BLOB);
            }

            ps.setString(2, obj.getUsername());
            ps.setString(3, obj.getEmail());
            ps.setString(4, obj.getPassword());
            ps.setString(5, obj.getFirstName());
            ps.setString(6, obj.getLastName());
            ps.setInt(7, obj.getUserId());

            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("updateUserProfile error: " + e.getMessage());
        }

        return row;
    }

    // LOGIN (only active & not banned)
    public int loginUser(UsersBean obj) {
        int i = 0;

        Connection con = DBConnection.getConnection();

        String sql = "SELECT u.*, r.name AS role_name "
                   + "FROM users u "
                   + "JOIN role r ON r.id = u.role_id "
                   + "WHERE u.email = ? "
                   + "  AND u.password = ? "
                   + "  AND u.is_ban = 0 "
                   + "  AND u.is_deactivate = 0";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, obj.getEmail());
            ps.setString(2, obj.getPassword());

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                fillUserFromResult(obj, rs);
                i = 1;
            }
        } catch (SQLException e) {
            System.out.println("Login user : " + e.getMessage());
        }

        return i;
    }

    // find user even if banned / deactivated (for message)
    public UsersBean findByEmailAndPassword(String email, String password) {
        UsersBean user = null;

        Connection con = DBConnection.getConnection();
        String sql = "SELECT u.*, r.name AS role_name "
                   + "FROM users u "
                   + "JOIN role r ON r.id = u.role_id "
                   + "WHERE u.email = ? AND u.password = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                user = new UsersBean();
                fillUserFromResult(user, rs);
            }
        } catch (SQLException e) {
            System.out.println("findByEmailAndPassword : " + e.getMessage());
        }

        return user;
    }

    // LIST ALL USERS
    public List<UsersBean> getAllUsers() {
        List<UsersBean> list = new ArrayList<>();

        Connection con = DBConnection.getConnection();
        String sql = "SELECT u.*, r.name AS role_name "
                   + "FROM users u "
                   + "JOIN role r ON r.id = u.role_id";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                UsersBean user = new UsersBean();
                fillUserFromResult(user, rs);
                list.add(user);
            }
        } catch (SQLException e) {
            System.out.println("Get all users : " + e.getMessage());
        }

        return list;
    }

    // UPDATE BAN FLAG
    public int updateBan(int userId, boolean ban) {
        int i = 0;

        Connection con = DBConnection.getConnection();
        String sql = "UPDATE users SET is_ban=? WHERE user_id=?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setBoolean(1, ban);
            ps.setInt(2, userId);

            i = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Update ban : " + e.getMessage());
        }

        return i;
    }

    // UPDATE DEACTIVATE FLAG
    public int updateDeactivate(int userId, boolean deactivate) {
        int i = 0;
        Connection con = DBConnection.getConnection();
        String sql = "UPDATE users SET is_deactivate=? WHERE user_id=?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setBoolean(1, deactivate);
            ps.setInt(2, userId);
            i = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Update deactivate : " + e.getMessage());
        }

        return i;
    }

    // Used by BanCheckFilter and admin profile to reload latest status
    public UsersBean getUserById(int userId) {
        UsersBean user = null;
        Connection con = DBConnection.getConnection();
        String sql = "SELECT u.*, r.name AS role_name "
                   + "FROM users u "
                   + "JOIN role r ON r.id = u.role_id "
                   + "WHERE u.user_id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                user = new UsersBean();
                fillUserFromResult(user, rs);
            }
        } catch (SQLException e) {
            System.out.println("getUserById error: " + e.getMessage());
        }

        return user;
    }

    // helper to avoid duplicate code
    private void fillUserFromResult(UsersBean user, ResultSet rs) throws SQLException {
        user.setUserId(rs.getInt("user_id"));
        user.setRoleId(rs.getInt("role_id"));
        user.setUsername(rs.getString("username"));
        user.setEmail(rs.getString("email"));
        user.setPassword(rs.getString("password"));
        user.setFirstName(rs.getString("first_name"));
        user.setLastName(rs.getString("last_name"));
        user.setCreateAt(rs.getTimestamp("create_at"));
        user.setBan(rs.getBoolean("is_ban"));
        user.setRoleName(rs.getString("role_name"));
        user.setProfile(rs.getBytes("profile"));
        user.setDeactivate(rs.getBoolean("is_deactivate"));
    }
}
