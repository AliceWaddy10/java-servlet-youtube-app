package Repository;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import Model.NotificationBean;
import util.TimeAgoUtil;

public class NotificationRepository {

    // create notifications for ALL subscribers of a channel when a video is uploaded
    public void addNotificationsForNewVideo(int channelId, int videoId) {
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("addNotificationsForNewVideo: connection is null");
            return;
        }

        String sql =
            "INSERT INTO notification (user_id, video_id, created_at, is_read) " +
            "SELECT s.user_id, ?, NOW(), 0 " +
            "FROM subscription s " +
            "WHERE s.channel_id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, videoId);
            ps.setInt(2, channelId);
            int rows = ps.executeUpdate();
            System.out.println("addNotificationsForNewVideo: inserted " + rows + " notifications");
        } catch (SQLException e) {
            System.out.println("addNotificationsForNewVideo error: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public List<NotificationBean> getNotificationsByUser(int userId) {
        List<NotificationBean> list = new ArrayList<>();
        Connection con = DBConnection.getConnection();
        if (con == null) return list;

        String sql =
            "SELECT n.id, n.user_id, n.video_id, n.created_at, n.is_read, " +
            "       v.title, v.thumbnail, v.created_at AS video_created, " +
            "       c.name AS channel_name " +
            "FROM notification n " +
            "JOIN video v   ON v.id = n.video_id " +
            "JOIN channel c ON c.id = v.channel_id " +
            "WHERE n.user_id = ? " +
            "ORDER BY n.created_at DESC";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    NotificationBean nb = new NotificationBean();
                    nb.setId(rs.getInt("id"));
                    nb.setUserId(rs.getInt("user_id"));
                    nb.setVideoId(rs.getInt("video_id"));
                    nb.setCreatedAt(rs.getTimestamp("created_at"));
                    nb.setRead(rs.getBoolean("is_read"));  // 0 -> false, 1 -> true
                    nb.setVideoTitle(rs.getString("title"));
                    nb.setThumbnail(rs.getBytes("thumbnail"));
                    nb.setChannelName(rs.getString("channel_name"));
                    nb.setTimeAgo(TimeAgoUtil.toTimeAgo(rs.getTimestamp("video_created")));
                    list.add(nb);
                }
            }
        } catch (SQLException e) {
            System.out.println("getNotificationsByUser error: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    // mark all notifications as read (is_read = 1) for a user
    public void markAllRead(int userId) {
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("markAllRead: connection is null");
            return;
        }

        String sql = "UPDATE notification " +
                     "SET is_read = 1 " +
                     "WHERE user_id = ? AND is_read = 0";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("markAllRead error: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // count unread notifications (is_read = 0)
    public int countUnread(int userId) {
        int count = 0;
        Connection con = DBConnection.getConnection();
        if (con == null) return 0;

        String sql = "SELECT COUNT(*) AS cnt " +
                     "FROM notification " +
                     "WHERE user_id = ? AND is_read = 0";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    count = rs.getInt("cnt");
                }
            }
        } catch (SQLException e) {
            System.out.println("countUnread error: " + e.getMessage());
            e.printStackTrace();
        }
        return count;
    }

    // hide a single notification (delete)
    public void hideNotification(int notificationId, int userId) {
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("hideNotification: connection is null");
            return;
        }

        String sql = "DELETE FROM notification WHERE id = ? AND user_id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, notificationId);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("hideNotification error: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // delete all notifications for a user from one channel
    // (notification table has NO channel_id → join with video)
    public void deleteByChannel(int userId, int channelId) {
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("deleteByChannel: connection is null");
            return;
        }

        String sql =
            "DELETE FROM notification " +
            "WHERE user_id = ? " +
            "  AND video_id IN (SELECT id FROM video WHERE channel_id = ?)";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, channelId);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("deleteByChannel error: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
