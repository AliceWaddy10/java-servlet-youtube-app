package Repository;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import Model.VideoBean;
import util.TimeAgoUtil;

public class VideoRepository {

    // =========================
    // CREATE VIDEO
    // =========================
    public int createVideo(VideoBean v) {
        int generatedId = 0;
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("createVideo: connection is null");
            return 0;
        }

        String sql = "INSERT INTO video " +
                "(channel_id, title, description, category_id, video_file, thumbnail, view, status, duration_seconds, created_at) " +
                "VALUES (?, ?, ?, ?, ?, ?, 0, ?, ?, NOW())";

        try (PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, v.getChannelId());
            ps.setString(2, v.getTitle());
            ps.setString(3, v.getDescription());
            ps.setInt(4, v.getCategoryId());
            ps.setBytes(5, v.getVideoFile());

            if (v.getThumbnail() != null)
                ps.setBytes(6, v.getThumbnail());
            else
                ps.setNull(6, Types.LONGVARBINARY);

            ps.setBoolean(7, v.isStatus());

            if (v.getDurationSeconds() != null)
                ps.setInt(8, v.getDurationSeconds());
            else
                ps.setNull(8, Types.INTEGER);

            int row = ps.executeUpdate();
            if (row > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) generatedId = rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            System.out.println("createVideo error: " + e.getMessage());
        }

        return generatedId;
    }


    // =========================
    // MAP RESULTSET → BEAN
    // =========================
    private VideoBean mapRow(ResultSet rs) throws SQLException {
        VideoBean v = new VideoBean();

        v.setId(rs.getInt("id"));
        v.setChannelId(rs.getInt("channel_id"));
        v.setTitle(rs.getString("title"));
        v.setDescription(rs.getString("description"));
        v.setCategoryId(rs.getInt("category_id"));
        v.setView(rs.getInt("view"));
        v.setStatus(rs.getBoolean("status"));
        v.setCreatedAt(rs.getTimestamp("created_at"));
        v.setVideoFile(rs.getBytes("video_file"));
        v.setThumbnail(rs.getBytes("thumbnail"));

        Integer duration = rs.getObject("duration_seconds", Integer.class);
        v.setDurationSeconds(duration);

        // soft delete fields
        try { v.setDeleted(rs.getBoolean("is_delete")); } catch (SQLException ignore) {}
        try { v.setDeletedAt(rs.getTimestamp("deleted_at")); } catch (SQLException ignore) {}

        try { v.setChannelName(rs.getString("channel_name")); } catch (SQLException ignore) {}

        if (v.getCreatedAt() != null)
            v.setTimeAgo(TimeAgoUtil.toTimeAgo(v.getCreatedAt()));

        return v;
    }


    // =========================
    // GET ONE VIDEO (ONLY NON-DELETED)
    // =========================
    public VideoBean getVideoById(int id) {
        VideoBean v = null;
        Connection con = DBConnection.getConnection();
        if (con == null) return null;

        String sql =
                "SELECT v.*, c.name AS channel_name " +
                "FROM video v " +
                "JOIN channel c ON c.id = v.channel_id " +
                "WHERE v.id = ? AND v.is_delete = 0";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) v = mapRow(rs);
            }
        } catch (SQLException e) {
            System.out.println("getVideoById error: " + e.getMessage());
        }

        return v;
    }


    // =========================
    // UPDATE VIDEO (ONLY IF NOT DELETED)
    // =========================
    public int updateVideo(VideoBean v) {
        int row = 0;
        Connection con = DBConnection.getConnection();
        if (con == null) return 0;

        String sql = "UPDATE video SET "
                + "title=?, description=?, category_id=?, status=?, "
                + "video_file=?, thumbnail=?, duration_seconds=? "
                + "WHERE id=? AND is_delete=0";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, v.getTitle());
            ps.setString(2, v.getDescription());
            ps.setInt(3, v.getCategoryId());
            ps.setBoolean(4, v.isStatus());
            ps.setBytes(5, v.getVideoFile());

            if (v.getThumbnail() != null)
                ps.setBytes(6, v.getThumbnail());
            else
                ps.setNull(6, Types.LONGVARBINARY);

            if (v.getDurationSeconds() != null)
                ps.setInt(7, v.getDurationSeconds());
            else
                ps.setNull(7, Types.INTEGER);

            ps.setInt(8, v.getId());

            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("updateVideo error: " + e.getMessage());
        }

        return row;
    }


    // =========================
    // SOFT DELETE VIDEO
    // =========================
    public int deleteVideo(int id) {
        int row = 0;
        Connection con = DBConnection.getConnection();
        if (con == null) return 0;

        String sql =
                "UPDATE video SET is_delete=1, deleted_at=NOW() " +
                "WHERE id=? AND is_delete=0";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("soft delete error: " + e.getMessage());
        }

        purgeOldDeletedVideos(); // auto delete old ones
        return row;
    }


    // =========================
    // HARD DELETE (AFTER 30 DAYS)
    // =========================
    public int purgeOldDeletedVideos() {
        int row = 0;
        Connection con = DBConnection.getConnection();
        if (con == null) return 0;

        String sql =
                "DELETE FROM video " +
                "WHERE is_delete=1 AND deleted_at < (NOW() - INTERVAL 30 DAY)";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("purgeOldDeletedVideos error: " + e.getMessage());
        }

        return row;
    }


    // =========================
    // RESTORE (UNDO DELETE)
    // =========================
    public int restoreVideo(int id) {
        purgeOldDeletedVideos(); // clean expired before restoring

        int row = 0;
        Connection con = DBConnection.getConnection();
        if (con == null) return 0;

        String sql =
                "UPDATE video SET is_delete=0, deleted_at=NULL " +
                "WHERE id=? AND is_delete=1 " +
                "AND deleted_at >= (NOW() - INTERVAL 30 DAY)";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("restoreVideo error: " + e.getMessage());
        }

        return row;
    }


    // =========================
    // GET NON-DELETED VIDEOS (GLOBAL, ONLY ACTIVE CHANNELS)
    // =========================
    public List<VideoBean> getAllVideos() {
        List<VideoBean> list = new ArrayList<>();
        Connection con = DBConnection.getConnection();
        if (con == null) return list;

        String sql =
                "SELECT v.*, c.name AS channel_name " +
                "FROM video v " +
                "JOIN channel c ON c.id = v.channel_id " +
                "WHERE v.is_delete = 0 " +
                "  AND v.status = 1 " +
                "  AND c.is_deactivate = 0 " +        // <<< NEW: ignore deactivated channels
                "ORDER BY v.created_at DESC";

        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) list.add(mapRow(rs));

        } catch (SQLException e) {
            System.out.println("getAllVideos error: " + e.getMessage());
        }

        return list;
    }


    // =========================
    // GET NON-DELETED VIDEOS BY CATEGORY (ONLY ACTIVE CHANNELS)
    // =========================
    public List<VideoBean> getVideosByCategory(int categoryId) {
        List<VideoBean> list = new ArrayList<>();
        Connection con = DBConnection.getConnection();
        if (con == null) return list;

        String sql =
                "SELECT v.*, c.name AS channel_name " +
                "FROM video v " +
                "JOIN channel c ON c.id = v.channel_id " +
                "WHERE v.category_id=? " +
                "  AND v.is_delete=0 " +
                "  AND v.status=1 " +
                "  AND c.is_deactivate = 0 " +        // <<< NEW
                "ORDER BY v.created_at DESC";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, categoryId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }

        } catch (SQLException e) {
            System.out.println("getVideosByCategory error: " + e.getMessage());
        }

        return list;
    }


    // =========================
    // GET VIDEOS BY CHANNEL (ONLY NON-DELETED)
    // (Owner can still see even if deactivated; check is in Servlet)
    // =========================
    public List<VideoBean> getVideosByChannel(int channelId) {
        List<VideoBean> list = new ArrayList<>();
        Connection con = DBConnection.getConnection();
        if (con == null) return list;

        String sql =
                "SELECT v.*, c.name AS channel_name " +
                "FROM video v " +
                "JOIN channel c ON c.id = v.channel_id " +
                "WHERE v.channel_id=? AND v.is_delete=0 " +
                "ORDER BY v.created_at DESC";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, channelId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }

        } catch (SQLException e) {
            System.out.println("getVideosByChannel error: " + e.getMessage());
        }

        return list;
    }


    // =========================
    // GET RECENTLY DELETED (WITHIN 30 DAYS)
    // =========================
    public List<VideoBean> getRecentlyDeletedVideosByChannel(int channelId) {
        List<VideoBean> list = new ArrayList<>();
        Connection con = DBConnection.getConnection();
        if (con == null) return list;

        String sql =
            "SELECT v.*, c.name AS channel_name " +
            "FROM video v " +
            "JOIN channel c ON c.id = v.channel_id " +
            "WHERE v.channel_id = ? " +
            "  AND v.is_delete = 1 " +
            "  AND v.deleted_at >= (NOW() - INTERVAL 30 DAY) " +
            "ORDER BY v.deleted_at DESC";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, channelId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        } catch (SQLException e) {
            System.out.println("getRecentlyDeletedVideosByChannel error: " + e.getMessage());
        }

        return list;
    }



    // =========================
    // INCREMENT VIEW
    // =========================
    public void incrementViewCount(int videoId) {
        Connection con = DBConnection.getConnection();
        if (con == null) return;

        String sql =
                "UPDATE video SET view=view+1 " +
                "WHERE id=? AND is_delete=0";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, videoId);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("incrementViewCount error: " + e.getMessage());
        }
    }

    // Load video by id, including soft-deleted ones (is_delete can be 0 or 1)
    public VideoBean getVideoByIdIncludingDeleted(int id) {
        VideoBean v = null;
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("getVideoByIdIncludingDeleted: connection is null");
            return null;
        }

        String sql = "SELECT v.* FROM video v WHERE v.id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    v = mapRow(rs);
                }
            }
        } catch (SQLException e) {
            System.out.println("getVideoByIdIncludingDeleted error: " + e.getMessage());
            e.printStackTrace();
        }

        return v;
    }
    
    
    
    public List<VideoBean> getTrendingVideos(int minViews, int maxResults) {
        List<VideoBean> list = new ArrayList<>();

        String sql =
            "SELECT * FROM video " +
            "WHERE view >= ? " +      // only videos with enough views
            "ORDER BY view DESC " +   // highest views first
            "LIMIT ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, minViews);
            ps.setInt(2, maxResults);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToVideoBean(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    /**
     * Convenience: default minViews = 20, top 50.
     */
    public List<VideoBean> getTrendingVideos() {
        return getTrendingVideos(20, 50);
    }
    
    private VideoBean mapRowToVideoBean(ResultSet rs) throws SQLException {
        VideoBean v = new VideoBean();

        v.setId(rs.getInt("id"));
        v.setTitle(rs.getString("title"));
        v.setDescription(rs.getString("description"));
        v.setChannelId(rs.getInt("channel_id"));

        // If you don’t have channel_name column, remove this try/catch
        try {
            v.setChannelName(rs.getString("channel_name"));
        } catch (SQLException ignore) {}

        v.setView(rs.getInt("view"));
        v.setDurationSeconds(rs.getInt("duration_seconds"));
        v.setCategoryId(rs.getInt("category_id"));
        v.setCreatedAt(rs.getTimestamp("created_at"));
        // map other fields as needed

        return v;
    }

}
