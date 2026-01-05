package Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import Model.SubscriptionBean;

public class SubscriptionRepository {

    // CREATE – subscribe a user to a channel
    public int addSubscription(int userId, int channelId) {
        // avoid duplicate subscription
        if (isSubscribed(userId, channelId)) {
            return 0;
        }

        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("addSubscription: connection is null");
            return 0;
        }

        String sql =
            "INSERT INTO subscription (user_id, channel_id, created_at) " +
            "VALUES (?, ?, NOW())";

        int row = 0;
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, channelId);
            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("addSubscription error: " + e.getMessage());
        }

        return row;
    }

    // READ – check if user already subscribed to channel
    public boolean isSubscribed(int userId, int channelId) {
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("isSubscribed: connection is null");
            return false;
        }

        String sql =
            "SELECT 1 FROM subscription " +
            "WHERE user_id = ? AND channel_id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, channelId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            System.out.println("isSubscribed error: " + e.getMessage());
        }

        return false;
    }

    // READ – list subscriptions of a user (join channel/user for names)
    public List<SubscriptionBean> getSubscriptionsByUser(int userId) {
        List<SubscriptionBean> list = new ArrayList<>();

        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("getSubscriptionsByUser: connection is null");
            return list;
        }

        String sql =
            "SELECT s.subscription_id, s.user_id, s.channel_id, s.created_at, " +
            "       c.name AS channel_name, " +
            "       CONCAT(u.first_name, ' ', u.last_name) AS user_name " +
            "FROM subscription s " +
            "JOIN channel c ON c.id = s.channel_id " +
            "JOIN users u   ON u.user_id = s.user_id " +
            "WHERE s.user_id = ? " +
            "ORDER BY c.name ASC";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    SubscriptionBean sb = new SubscriptionBean();
                    sb.setSubscriptionId(rs.getInt("subscription_id"));
                    sb.setUserId(rs.getInt("user_id"));
                    sb.setChannelId(rs.getInt("channel_id"));
                    sb.setCreatedAt(rs.getTimestamp("created_at"));
                    sb.setChannelName(rs.getString("channel_name"));
                    sb.setUserName(rs.getString("user_name"));

                    list.add(sb);
                }
            }
        } catch (SQLException e) {
            System.out.println("getSubscriptionsByUser error: " + e.getMessage());
        }

        return list;
    }

    // DELETE – unsubscribe by user + channel
    public int deleteSubscription(int userId, int channelId) {
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("deleteSubscription: connection is null");
            return 0;
        }

        String sql =
            "DELETE FROM subscription " +
            "WHERE user_id = ? AND channel_id = ?";

        int row = 0;
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, channelId);
            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("deleteSubscription error: " + e.getMessage());
        }

        return row;
    }

    // optional: count subscribers of a channel
    public int countSubscribers(int channelId) {
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("countSubscribers: connection is null");
            return 0;
        }

        String sql =
            "SELECT COUNT(*) AS cnt FROM subscription WHERE channel_id = ?";

        int count = 0;
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, channelId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    count = rs.getInt("cnt");
                }
            }
        } catch (SQLException e) {
            System.out.println("countSubscribers error: " + e.getMessage());
        }

        return count;
    }
}
