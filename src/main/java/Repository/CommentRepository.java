package Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.sql.Types;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import Model.CommentBean;

public class CommentRepository {

    private static final String INSERT =
        "INSERT INTO comment (channel_id, video_id, comment, parent_id, created_at) " +
        "VALUES (?, ?, ?, ?, NOW())";

    private static final String SELECT_BY_VIDEO =
        "SELECT c.id, c.channel_id, c.video_id, c.comment, c.parent_id, " +
        "       c.created_at, c.edited_at, " +
        "       ch.name AS channel_name, " +
        "       COALESCE(SUM(CASE WHEN cr.reaction = 0 THEN 1 ELSE 0 END), 0) AS like_count, " +
        "       COALESCE(SUM(CASE WHEN cr.reaction = 1 THEN 1 ELSE 0 END), 0) AS dislike_count, " +
        "       MAX(CASE WHEN cr.channel_id = ? AND cr.reaction = 0 THEN 1 ELSE 0 END) AS liked_me, " +
        "       MAX(CASE WHEN cr.channel_id = ? AND cr.reaction = 1 THEN 1 ELSE 0 END) AS disliked_me " +
        "FROM comment c " +
        "LEFT JOIN channel ch ON ch.id = c.channel_id " +
        "LEFT JOIN comment_reaction cr ON cr.comment_id = c.id " +
        "WHERE c.video_id = ? " +
        "GROUP BY c.id, c.channel_id, c.video_id, c.comment, c.parent_id, " +
        "         c.created_at, c.edited_at, ch.name " +
        "ORDER BY c.id ASC";

    private static final String SELECT_BY_ID =
        "SELECT id, channel_id, video_id, comment, parent_id, created_at, edited_at " +
        "FROM comment WHERE id = ?";

    // update comment text + edited_at
    private static final String UPDATE_COMMENT_TEXT =
        "UPDATE comment SET comment = ?, edited_at = NOW() WHERE id = ?";

    // delete replies + parent
    private static final String DELETE_REPLIES =
        "DELETE FROM comment WHERE parent_id = ?";
    private static final String DELETE_COMMENT =
        "DELETE FROM comment WHERE id = ? AND channel_id = ?";

    /* ======================= INSERT ======================= */

    public void insert(CommentBean c) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT)) {

            if (c.getChannelId() == null) {
                ps.setNull(1, Types.INTEGER);
            } else {
                ps.setInt(1, c.getChannelId());
            }

            ps.setInt(2, c.getVideoId());
            ps.setString(3, c.getComment());

            if (c.getParentId() == null) {
                ps.setNull(4, Types.INTEGER);
            } else {
                ps.setInt(4, c.getParentId());
            }

            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    /* ================== SELECT BY VIDEO =================== */

    public List<CommentBean> getCommentsByVideo(int videoId, Integer currentChannelId) {

        Map<Integer, CommentBean> map = new LinkedHashMap<>();
        List<CommentBean> roots = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_VIDEO)) {

            if (currentChannelId == null) {
                ps.setNull(1, Types.INTEGER);
                ps.setNull(2, Types.INTEGER);
            } else {
                ps.setInt(1, currentChannelId);
                ps.setInt(2, currentChannelId);
            }

            ps.setInt(3, videoId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    CommentBean c = new CommentBean();
                    c.setId(rs.getInt("id"));

                    int chId = rs.getInt("channel_id");
                    c.setChannelId(rs.wasNull() ? null : chId);

                    c.setVideoId(rs.getInt("video_id"));
                    c.setComment(rs.getString("comment"));

                    int parent = rs.getInt("parent_id");
                    c.setParentId(rs.wasNull() ? null : parent);

                    Timestamp created = rs.getTimestamp("created_at");
                    Timestamp edited  = rs.getTimestamp("edited_at");
                    c.setCreatedAt(created);
                    c.setEditedAt(edited);
                    c.setChannelName(rs.getString("channel_name"));

                    c.setLikeCount(rs.getInt("like_count"));
                    c.setDislikeCount(rs.getInt("dislike_count"));
                    c.setLikedByCurrentChannel(rs.getInt("liked_me") == 1);
                    c.setDislikedByCurrentChannel(rs.getInt("disliked_me") == 1);

                    // time-ago strings
                    c.setTimeAgo(formatTimeAgo(created));
                    if (edited != null) {
                        c.setEditedTimeAgo(formatTimeAgo(edited));
                    }

                    c.setTotalReplyCount(0);
                    map.put(c.getId(), c);
                }
            }

            // build tree
            for (CommentBean c : map.values()) {
                Integer parentId = c.getParentId();
                if (parentId == null) {
                    roots.add(c);
                } else {
                    CommentBean parent = map.get(parentId);
                    if (parent != null) {
                        parent.getReplies().add(c);
                    } else {
                        roots.add(c);
                    }
                }
            }

            for (CommentBean root : roots) {
                populateReplyCount(root);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return roots;
    }

    private void populateReplyCount(CommentBean comment) {
        if (comment.getReplies() != null && !comment.getReplies().isEmpty()) {
            for (CommentBean reply : comment.getReplies()) {
                populateReplyCount(reply);
            }
            int totalCount = comment.calculateTotalReplyCount();
            comment.setTotalReplyCount(totalCount);
        } else {
            comment.setTotalReplyCount(0);
        }
    }

    /* ====================== FIND BY ID ===================== */

    public CommentBean findById(int id) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_ID)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    CommentBean c = new CommentBean();
                    c.setId(rs.getInt("id"));

                    int chId = rs.getInt("channel_id");
                    c.setChannelId(rs.wasNull() ? null : chId);

                    c.setVideoId(rs.getInt("video_id"));
                    c.setComment(rs.getString("comment"));

                    int parent = rs.getInt("parent_id");
                    c.setParentId(rs.wasNull() ? null : parent);

                    Timestamp created = rs.getTimestamp("created_at");
                    Timestamp edited  = rs.getTimestamp("edited_at");
                    c.setCreatedAt(created);
                    c.setEditedAt(edited);

                    // also fill the time-ago strings here, in case this bean is shown alone
                    c.setTimeAgo(formatTimeAgo(created));
                    if (edited != null) {
                        c.setEditedTimeAgo(formatTimeAgo(edited));
                    }

                    return c;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    /* ==================== UPDATE TEXT ====================== */

    public boolean updateCommentText(int commentId, String newText) {
        if (newText == null) return false;

        newText = newText.trim();
        if (newText.isEmpty()) return false;

        // avoid "Data too long" for VARCHAR(200)
        if (newText.length() > 200) {
            newText = newText.substring(0, 200);
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE_COMMENT_TEXT)) {

            ps.setString(1, newText);
            ps.setInt(2, commentId);

            int updated = ps.executeUpdate();
            return updated > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /* ==================== DELETE COMMENT =================== */

    public boolean deleteComment(int commentId, int currentChannelId) {
        try (Connection con = DBConnection.getConnection()) {

            try (PreparedStatement psDelReplies = con.prepareStatement(DELETE_REPLIES)) {
                psDelReplies.setInt(1, commentId);
                psDelReplies.executeUpdate();
            }

            try (PreparedStatement psDel = con.prepareStatement(DELETE_COMMENT)) {
                psDel.setInt(1, commentId);
                psDel.setInt(2, currentChannelId);
                int deleted = psDel.executeUpdate();
                return deleted > 0;
            }

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /* ============== helper: "x minutes ago" text ============== */

    private static String formatTimeAgo(Timestamp ts) {
        if (ts == null) return "";

        long now = System.currentTimeMillis();
        long diffMillis = now - ts.getTime();
        if (diffMillis < 0) diffMillis = 0;

        long seconds = diffMillis / 1000;
        long minutes = seconds / 60;
        long hours   = minutes / 60;
        long days    = hours / 24;

        if (seconds < 60) {
            return "just now";
        } else if (minutes < 60) {
            return minutes + (minutes == 1 ? " minute ago" : " minutes ago");
        } else if (hours < 24) {
            return hours + (hours == 1 ? " hour ago" : " hours ago");
        } else if (days < 7) {
            return days + (days == 1 ? " day ago" : " days ago");
        } else {
            long weeks = days / 7;
            if (weeks < 4) {
                return weeks + (weeks == 1 ? " week ago" : " weeks ago");
            } else {
                long months = days / 30;
                if (months < 12) {
                    return months + (months == 1 ? " month ago" : " months ago");
                } else {
                    long years = days / 365;
                    return years + (years == 1 ? " year ago" : " years ago");
                }
            }
        }
    }
}
