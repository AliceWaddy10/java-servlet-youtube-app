package Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

import Model.ChannelBean;

public class ChannelRepository {

    // ===== DUPLICATE NAME CHECKS =====

    // used when creating (any channel with this name?)
    public boolean existsByName(String name) {
        boolean exists = false;
        Connection con = DBConnection.getConnection();

        String sql = "SELECT 1 FROM channel WHERE name = ? LIMIT 1";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, name);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    exists = true;
                }
            }
        } catch (SQLException e) {
            System.out.println("existsByName error: " + e.getMessage());
        }

        return exists;
    }

    // used when updating (any OTHER channel with this name?)
    public boolean existsByNameExceptId(String name, int id) {
        boolean exists = false;
        Connection con = DBConnection.getConnection();

        String sql = "SELECT 1 FROM channel WHERE name = ? AND id <> ? LIMIT 1";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, name);
            ps.setInt(2, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    exists = true;
                }
            }
        } catch (SQLException e) {
            System.out.println("existsByNameExceptId error: " + e.getMessage());
        }

        return exists;
    }

    // ===== NEW: COUNT CHANNELS BY USER =====
    public int countChannelsByUser(int userId) {
        int count = 0;
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("countChannelsByUser: connection is null");
            return 0;
        }

        String sql = "SELECT COUNT(*) FROM channel WHERE user_id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    count = rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            System.out.println("countChannelsByUser error: " + e.getMessage());
        }

        return count;
    }

    // ===== CREATE =====
    public int createChannel(ChannelBean ch) {
        int row = 0;
        Connection con = DBConnection.getConnection();

        String sql = "INSERT INTO channel "
                   + "(user_id, name, description, profile, created_at, is_ban, is_deactivate) "
                   + "VALUES (?, ?, ?, ?, NOW(), ?, ?)";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, ch.getUserId());
            ps.setString(2, ch.getName());

            if (ch.getDescription() != null) {
                ps.setString(3, ch.getDescription());
            } else {
                ps.setNull(3, Types.VARCHAR);
            }

            if (ch.getProfile() != null) {
                ps.setBytes(4, ch.getProfile());
            } else {
                ps.setNull(4, Types.BLOB);
            }

            ps.setBoolean(5, ch.isBan());
            ps.setBoolean(6, ch.isDeactivate()); // default false (0)

            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Create channel error: " + e.getMessage());
        }

        return row;
    }

    // ===== READ =====

    // get channel by id
    public ChannelBean getChannelById(int id) {
        ChannelBean ch = null;
        Connection con = DBConnection.getConnection();

        String sql = "SELECT c.*, CONCAT(u.first_name, ' ', u.last_name) AS owner_name "
                   + "FROM channel c "
                   + "JOIN users u ON u.user_id = c.user_id "
                   + "WHERE c.id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                ch = fillChannelFromResult(rs);
            }
        } catch (SQLException e) {
            System.out.println("Get channel by id error: " + e.getMessage());
        }

        return ch;
    }

    // list all channels (for admin view, including banned/deactivated)
    public List<ChannelBean> getAllChannels() {
        List<ChannelBean> list = new ArrayList<>();
        Connection con = DBConnection.getConnection();

        String sql = "SELECT c.*, CONCAT(u.first_name, ' ', u.last_name) AS owner_name "
                   + "FROM channel c "
                   + "JOIN users u ON u.user_id = c.user_id "
                   + "ORDER BY c.created_at DESC";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ChannelBean ch = fillChannelFromResult(rs);
                list.add(ch);
            }
        } catch (SQLException e) {
            System.out.println("Get all channels error: " + e.getMessage());
        }

        return list;
    }

    // list channels owned by a user (for user area)
    public List<ChannelBean> getChannelsByUser(int userId) {
        List<ChannelBean> list = new ArrayList<>();
        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM channel WHERE user_id = ? ORDER BY created_at DESC";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ChannelBean ch = new ChannelBean();
                ch.setId(rs.getInt("id"));
                ch.setUserId(rs.getInt("user_id"));
                ch.setName(rs.getString("name"));
                ch.setDescription(rs.getString("description"));
                ch.setProfile(rs.getBytes("profile"));
                ch.setCreatedAt(rs.getTimestamp("created_at"));
                ch.setBan(rs.getBoolean("is_ban"));
                ch.setDeactivate(rs.getBoolean("is_deactivate"));
                list.add(ch);
            }
        } catch (SQLException e) {
            System.out.println("Get channels by user error: " + e.getMessage());
        }

        return list;
    }

    // update ban flag on channel (admin)
    public int updateBan(int channelId, boolean ban) {
        int row = 0;
        Connection con = DBConnection.getConnection();
        String sql = "UPDATE channel SET is_ban = ? WHERE id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setBoolean(1, ban);
            ps.setInt(2, channelId);
            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Update channel ban error: " + e.getMessage());
        }

        return row;
    }

    // update deactivate flag on channel
    public int updateDeactivate(int channelId, boolean deactivate) {
        int row = 0;
        Connection con = DBConnection.getConnection();
        String sql = "UPDATE channel SET is_deactivate = ? WHERE id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setBoolean(1, deactivate);
            ps.setInt(2, channelId);
            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Update channel deactivate error: " + e.getMessage());
        }

        return row;
    }

    // update channel (name, description, optionally profile) for owner
    public int updateChannel(ChannelBean ch) {
        int row = 0;
        Connection con = DBConnection.getConnection();

        // COALESCE(?, profile) keeps old photo if parameter is null
        String sql = "UPDATE channel "
                   + "SET name = ?, description = ?, profile = COALESCE(?, profile) "
                   + "WHERE id = ? AND user_id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, ch.getName());

            if (ch.getDescription() != null) {
                ps.setString(2, ch.getDescription());
            } else {
                ps.setNull(2, Types.VARCHAR);
            }

            if (ch.getProfile() != null) {
                ps.setBytes(3, ch.getProfile());
            } else {
                ps.setNull(3, Types.BLOB); // COALESCE(null, profile) => profile
            }

            ps.setInt(4, ch.getId());
            ps.setInt(5, ch.getUserId());

            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Update channel error: " + e.getMessage());
        }

        return row;
    }

    // delete channel for owner
    public int deleteChannel(int id, int userId) {
        int row = 0;
        Connection con = DBConnection.getConnection();

        String sql = "DELETE FROM channel WHERE id = ? AND user_id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.setInt(2, userId);
            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Delete channel error: " + e.getMessage());
        }

        return row;
    }

    public List<ChannelBean> getChannelsByUserId(int userId) {
        List<ChannelBean> list = new ArrayList<>();
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("getChannelsByUserId: connection is null");
            return list;
        }

        String sql = "SELECT * FROM channel WHERE user_id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ChannelBean ch = new ChannelBean();
                    ch.setId(rs.getInt("id"));
                    ch.setUserId(rs.getInt("user_id"));
                    ch.setProfile(rs.getBytes("profile"));
                    ch.setName(rs.getString("name"));
                    ch.setDescription(rs.getString("description"));
                    ch.setCreatedAt(rs.getTimestamp("created_at"));
                    ch.setBan(rs.getBoolean("is_ban"));
                    ch.setDeactivate(rs.getBoolean("is_deactivate"));
                    list.add(ch);
                }
            }
        } catch (SQLException e) {
            System.out.println("getChannelsByUserId error: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    // helper
    private ChannelBean fillChannelFromResult(ResultSet rs) throws SQLException {
        ChannelBean ch = new ChannelBean();
        ch.setId(rs.getInt("id"));
        ch.setUserId(rs.getInt("user_id"));
        ch.setName(rs.getString("name"));
        ch.setDescription(rs.getString("description"));
        ch.setProfile(rs.getBytes("profile"));
        ch.setCreatedAt(rs.getTimestamp("created_at"));
        ch.setBan(rs.getBoolean("is_ban"));
        ch.setDeactivate(rs.getBoolean("is_deactivate"));
        ch.setOwnerName(rs.getString("owner_name"));
        return ch;
    }
}
