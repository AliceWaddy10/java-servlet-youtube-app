package Repository;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import Model.HistoryBean;
import util.TimeAgoUtil;

public class HistoryRepository {

    // public helper without position
    public void addOrUpdateWatch(int userId, int videoId) {
        addOrUpdateWatch(userId, videoId, null);
    }

    public void addOrUpdateWatch(int userId, int videoId, Integer lastPositionSeconds) {
        Connection con = null;
        PreparedStatement ps = null;
        try {
            con = DBConnection.getConnection();
            if (con == null) {
                System.out.println("addOrUpdateWatch: connection is null");
                return;
            }

            // 1) UPDATE existing row
            String updateSql =
                "UPDATE history " +
                "SET watched_at = NOW(), last_position_seconds = ? " +
                "WHERE user_id = ? AND video_id = ?";

            ps = con.prepareStatement(updateSql);

            if (lastPositionSeconds != null) {
                ps.setInt(1, lastPositionSeconds);
            } else {
                ps.setNull(1, Types.INTEGER);
            }
            ps.setInt(2, userId);
            ps.setInt(3, videoId);

            int updated = ps.executeUpdate();
            ps.close();

            // 2) If nothing updated, INSERT new
            if (updated == 0) {
                String insertSql =
                    "INSERT INTO history (user_id, video_id, last_position_seconds, watched_at) " +
                    "VALUES (?, ?, ?, NOW())";

                ps = con.prepareStatement(insertSql);
                ps.setInt(1, userId);
                ps.setInt(2, videoId);

                if (lastPositionSeconds != null) {
                    ps.setInt(3, lastPositionSeconds);
                } else {
                    ps.setNull(3, Types.INTEGER);
                }

                ps.executeUpdate();
                ps.close();
            }

            // 3) keep only latest 10 per user
            limitHistoryTo10(con, userId);

        } catch (SQLException e) {
            System.out.println("addOrUpdateWatch error: " + e.getMessage());
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException ignore) {}
        }
    }

    private void limitHistoryTo10(Connection con, int userId) throws SQLException {
        String sql =
            "DELETE FROM history " +
            "WHERE user_id = ? " +
            "AND history_id NOT IN ( " +
            "   SELECT history_id FROM ( " +
            "       SELECT history_id FROM history " +
            "       WHERE user_id = ? " +
            "       ORDER BY watched_at DESC " +
            "       LIMIT 10 " +
            "   ) AS t " +
            ")";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, userId);
            ps.executeUpdate();
        }
    }

    public List<HistoryBean> getHistoryByUser(int userId) {
        List<HistoryBean> list = new ArrayList<>();

        String sql =
            "SELECT h.history_id, h.user_id, h.video_id, h.watched_at, h.last_position_seconds, " +
            "       v.title AS video_title, c.name AS channel_name " +
            "FROM history h " +
            "JOIN video v   ON v.id = h.video_id " +
            "JOIN channel c ON c.id = v.channel_id " +
            "WHERE h.user_id = ? " +
            "ORDER BY h.watched_at DESC " +
            "LIMIT 10";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                HistoryBean h = new HistoryBean();
                h.setHistoryId(rs.getInt("history_id"));
                h.setUserId(rs.getInt("user_id"));
                h.setVideoId(rs.getInt("video_id"));
                h.setWatchedAt(rs.getTimestamp("watched_at"));
                h.setLastPositionSeconds((Integer) rs.getObject("last_position_seconds"));
                h.setVideoTitle(rs.getString("video_title"));
                h.setChannelName(rs.getString("channel_name"));
                h.setTimeAgo(TimeAgoUtil.toTimeAgo(h.getWatchedAt()));
                list.add(h);
            }
        } catch (SQLException e) {
            System.out.println("getHistoryByUser error: " + e.getMessage());
        }

        return list;
    }

    public void clearHistory(int userId) {
        String sql = "DELETE FROM history WHERE user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("clearHistory error: " + e.getMessage());
        }
    }
    
    public Integer getLastPositionSeconds(int userId, int videoId) {
        Integer result = null;
        String sql = "SELECT last_position_seconds FROM history " +  // fixed
                     "WHERE user_id = ? AND video_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, videoId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    int val = rs.getInt("last_position_seconds");
                    if (!rs.wasNull()) {
                        result = val;
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return result;
    }


}
