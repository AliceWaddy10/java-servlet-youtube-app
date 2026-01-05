package Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import Model.VideoReactionBean;
import Model.VideoBean;
import util.DBUtil;

public class VideoReactionRepository {

    private Connection getConnection() throws SQLException {
        return DBUtil.getConnection();
    }

    // ---------- BASIC CRUD ----------

    public void insert(VideoReactionBean bean) throws SQLException {
        String sql = "INSERT INTO videoreaction (user_user_id, video_id, reaction, create_at) "
                   + "VALUES (?, ?, ?, NOW())";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, bean.getUserId());
            ps.setInt(2, bean.getVideoId());
            ps.setBoolean(3, bean.isRaction());
            ps.executeUpdate();
        }
    }

    public void update(VideoReactionBean bean) throws SQLException {
        String sql = "UPDATE videoreaction "
                   + "SET reaction = ?, create_at = NOW() "
                   + "WHERE user_user_id = ? AND video_id = ?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setBoolean(1, bean.isRaction());
            ps.setInt(2, bean.getUserId());
            ps.setInt(3, bean.getVideoId());
            ps.executeUpdate();
        }
    }

    public void delete(int userId, int videoId) throws SQLException {
        String sql = "DELETE FROM videoreaction WHERE user_user_id = ? AND video_id = ?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, videoId);
            ps.executeUpdate();
        }
    }

    /**
     * Convenience method used by "remove from liked videos" button.
     * Same as delete(userId, videoId).
     */
    public void removeReaction(int userId, int videoId) throws SQLException {
        delete(userId, videoId);
    }

    public VideoReactionBean findByUserAndVideo(int userId, int videoId) throws SQLException {
        String sql = "SELECT user_user_id, video_id, reaction, create_at "
                   + "FROM videoreaction "
                   + "WHERE user_user_id = ? AND video_id = ?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, videoId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    VideoReactionBean bean = new VideoReactionBean();
                    bean.setUserId(rs.getInt("user_user_id"));
                    bean.setVideoId(rs.getInt("video_id"));
                    bean.setRaction(rs.getBoolean("reaction"));
                    bean.setCreatedAt(rs.getTimestamp("create_at"));
                    return bean;
                }
            }
        }
        return null;
    }

    public void toggleReaction(int userId, int videoId, boolean reaction) throws SQLException {
        VideoReactionBean existing = findByUserAndVideo(userId, videoId);

        if (existing == null) {
            VideoReactionBean bean = new VideoReactionBean();
            bean.setUserId(userId);
            bean.setVideoId(videoId);
            bean.setRaction(reaction);
            insert(bean);
        } else if (existing.isRaction() == reaction) {
            delete(userId, videoId);
        } else {
            existing.setRaction(reaction);
            update(existing);
        }
    }

    public List<VideoReactionBean> findByVideo(int videoId) throws SQLException {
        List<VideoReactionBean> list = new ArrayList<>();

        String sql = "SELECT user_user_id, video_id, reaction, create_at "
                   + "FROM videoreaction "
                   + "WHERE video_id = ? "
                   + "ORDER BY create_at DESC";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, videoId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    VideoReactionBean bean = new VideoReactionBean();
                    bean.setUserId(rs.getInt("user_user_id"));
                    bean.setVideoId(rs.getInt("video_id"));
                    bean.setRaction(rs.getBoolean("reaction"));
                    bean.setCreatedAt(rs.getTimestamp("create_at"));
                    list.add(bean);
                }
            }
        }

        return list;
    }

    public int countLikes(int videoId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM videoreaction "
                   + "WHERE video_id = ? AND reaction = 0";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, videoId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        }
    }

    public int countDislikes(int videoId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM videoreaction "
                   + "WHERE video_id = ? AND reaction = 1";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, videoId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        }
    }

    // ---------- Liked videos (with channel name + duration) ----------

    /**
     * Returns all videos that the given user has liked (reaction = 0),
     * including channel name and duration (in seconds).
     *
     * Assumes:
     *   video(channel_id, duration_seconds)
     *   channel(id, name)
     */
    public List<VideoBean> findLikedVideosByUser(int userId) throws SQLException {
        List<VideoBean> list = new ArrayList<>();

        String sql =
                "SELECT v.id, v.channel_id, v.title, v.description, " +
                "       v.created_at, v.view, v.status, v.category_id, v.thumbnail, " +
                "       v.duration_seconds, " +
                "       c.name AS channel_name " +
                "FROM videoreaction vr " +
                "JOIN video v ON vr.video_id = v.id " +
                "JOIN channel c ON v.channel_id = c.id " +
                "WHERE vr.user_user_id = ? " +
                "  AND vr.reaction = 0 " +
                "ORDER BY vr.create_at DESC";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    VideoBean video = new VideoBean();

                    video.setId(rs.getInt("id"));
                    video.setChannelId(rs.getInt("channel_id"));
                    video.setTitle(rs.getString("title"));
                    video.setDescription(rs.getString("description"));
                    video.setCreatedAt(rs.getTimestamp("created_at"));
                    video.setView(rs.getInt("view"));
                    video.setStatus(rs.getBoolean("status"));
                    video.setCategoryId(rs.getInt("category_id"));
                    video.setThumbnail(rs.getBytes("thumbnail"));

                    // duration seconds
                    video.setDurationSeconds(rs.getInt("duration_seconds"));

                    // channel name from JOIN
                    video.setChannelName(rs.getString("channel_name"));

                    list.add(video);
                }
            }
        }

        return list;
    }
}
