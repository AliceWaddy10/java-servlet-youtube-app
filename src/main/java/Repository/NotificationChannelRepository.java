package Repository;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import Model.NotificationChannelBean;

public class NotificationChannelRepository {

    private Connection getConnection() {
        return DBConnection.getConnection();
    }

    public void addNotification(NotificationChannelBean n) {
        String sql =
                "INSERT INTO notification_channel " +
                "(channel_id, actor_user_id, actor_channel_id, type, " +
                " video_id, comment_id, is_read, created_at) " +
                "VALUES (?, ?, ?, ?, ?, ?, 0, NOW())";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, n.getChannelId());

            if (n.getActorUserId() == null) ps.setNull(2, Types.INTEGER);
            else ps.setInt(2, n.getActorUserId());

            if (n.getActorChannelId() == null) ps.setNull(3, Types.INTEGER);
            else ps.setInt(3, n.getActorChannelId());

            ps.setString(4, n.getType());

            if (n.getVideoId() == null) ps.setNull(5, Types.INTEGER);
            else ps.setInt(5, n.getVideoId());

            if (n.getCommentId() == null) ps.setNull(6, Types.INTEGER);
            else ps.setInt(6, n.getCommentId());

            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public int countUnreadByChannel(int channelId) {
        String sql =
                "SELECT COUNT(*) FROM notification_channel " +
                "WHERE channel_id = ? AND is_read = 0";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, channelId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // >>> UPDATED: join to get actor name & video title
    public List<NotificationChannelBean> findByChannel(int channelId) {
        List<NotificationChannelBean> list = new ArrayList<>();

        String sql =
            "SELECT n.*, " +
            "       COALESCE(ac.name, CONCAT(u.first_name, ' ', u.last_name), 'Someone') AS actor_name, " +
            "       v.title AS video_title " +
            "FROM notification_channel n " +
            "LEFT JOIN users   u  ON n.actor_user_id   = u.user_id " +
            "LEFT JOIN channel ac ON n.actor_channel_id = ac.id " +
            "LEFT JOIN video   v  ON n.video_id        = v.id " +
            "WHERE n.channel_id = ? " +
            "ORDER BY n.created_at DESC";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, channelId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    NotificationChannelBean n = new NotificationChannelBean();
                    n.setId(rs.getInt("id"));
                    n.setChannelId(rs.getInt("channel_id"));
                    n.setActorUserId((Integer) rs.getObject("actor_user_id"));
                    n.setActorChannelId((Integer) rs.getObject("actor_channel_id"));
                    n.setType(rs.getString("type"));
                    n.setVideoId((Integer) rs.getObject("video_id"));
                    n.setCommentId((Integer) rs.getObject("comment_id"));
                    n.setRead(rs.getBoolean("is_read"));
                    n.setCreatedAt(rs.getTimestamp("created_at"));

                    n.setActorName(rs.getString("actor_name"));
                    n.setVideoTitle(rs.getString("video_title"));

                    list.add(n);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    public void markAllAsRead(int channelId) {
        String sql =
                "UPDATE notification_channel " +
                "SET is_read = 1 " +
                "WHERE channel_id = ? AND is_read = 0";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, channelId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
