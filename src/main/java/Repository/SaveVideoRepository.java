package Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import Model.VideoBean;
import util.TimeAgoUtil;

public class SaveVideoRepository {

    // Check if a video is saved by this user
    public boolean isSaved(int userId, int videoId) {
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("isSaved: connection is null");
            return false;
        }

        String sql = "SELECT 1 FROM savevideo WHERE user_id = ? AND video_id = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, videoId);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            System.out.println("isSaved error: " + e.getMessage());
            return false;
        }
    }

    // ADD save (like "Save to Watch later")
    public void add(int userId, int videoId) {
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("SaveVideo add: connection is null");
            return;
        }

        // MySQL style: ignore duplicate (user_id, video_id)
        String sql = "INSERT IGNORE INTO savevideo (user_id, video_id) VALUES (?, ?)";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, videoId);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("SaveVideo add error: " + e.getMessage());
        }
    }

    // DELETE save
    public void delete(int userId, int videoId) {
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("SaveVideo delete: connection is null");
            return;
        }

        String sql = "DELETE FROM savevideo WHERE user_id = ? AND video_id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, videoId);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("SaveVideo delete error: " + e.getMessage());
        }
    }

    // MAIN: get all saved videos for a user (for "Saved videos" page)
    public List<VideoBean> getSavedVideosByUser(int userId) {
        List<VideoBean> list = new ArrayList<>();

        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("getSavedVideosByUser: connection is null");
            return list;
        }

        String sql =
            "SELECT v.id, v.channel_id, v.title, v.description, v.created_at, " +
            "       v.view, v.status, v.category_id, v.duration_seconds, " +
            "       c.name AS channel_name " +
            "FROM savevideo sv " +
            "JOIN video v   ON v.id = sv.video_id " +
            "JOIN channel c ON c.id = v.channel_id " +
            "WHERE sv.user_id = ? " +
            "ORDER BY v.created_at DESC";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                VideoBean v = new VideoBean();
                v.setId(rs.getInt("id"));
                v.setChannelId(rs.getInt("channel_id"));
                v.setTitle(rs.getString("title"));
                v.setDescription(rs.getString("description"));
                v.setCreatedAt(rs.getTimestamp("created_at"));
                v.setView(rs.getInt("view"));
                v.setStatus(rs.getBoolean("status"));
                v.setCategoryId(rs.getInt("category_id"));

                // nullable duration
                Integer duration = rs.getObject("duration_seconds", Integer.class);
                v.setDurationSeconds(duration);

                v.setChannelName(rs.getString("channel_name"));
                v.setTimeAgo(TimeAgoUtil.toTimeAgo(v.getCreatedAt()));

                list.add(v);
            }
        } catch (SQLException e) {
            System.out.println("getSavedVideosByUser error: " + e.getMessage());
        }

        return list;
    }

    // Optional old name for compatibility
    public List<VideoBean> getSavedVideos(int userId) {
        return getSavedVideosByUser(userId);
    }
}
