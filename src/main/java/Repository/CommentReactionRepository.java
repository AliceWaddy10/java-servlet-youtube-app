package Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class CommentReactionRepository {

    // reaction: 0 = like (default), 1 = unlike
    private static final String UPSERT =
            "INSERT INTO comment_reaction (comment_id, channel_id, reaction) " +
            "VALUES (?, ?, ?) " +
            "ON DUPLICATE KEY UPDATE reaction = VALUES(reaction)";

    private static final String DELETE =
            "DELETE FROM comment_reaction WHERE comment_id = ? AND channel_id = ?";

    public void setReaction(int commentId, int channelId, int reaction) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPSERT)) {

            ps.setInt(1, commentId);
            ps.setInt(2, channelId);
            ps.setInt(3, reaction); // 0=like, 1=unlike
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void removeReaction(int commentId, int channelId) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE)) {

            ps.setInt(1, commentId);
            ps.setInt(2, channelId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Convenience methods (if you still want like/unlike names)
    public void like(int commentId, int channelId) {
        setReaction(commentId, channelId, 0);
    }

    public void unlike(int commentId, int channelId) {
        setReaction(commentId, channelId, 1);
    }
}
