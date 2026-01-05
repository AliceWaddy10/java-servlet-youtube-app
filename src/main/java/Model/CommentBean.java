package Model;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class CommentBean {

    private int id;

    /** Channel that authored the comment (required) */
    private Integer channelId;

    /** Video being commented on */
    private int videoId;

    /** Comment text */
    private String comment;

    /** Parent comment id for reply / nested thread (nullable) */
    private Integer parentId;

    /** DB timestamps */
    private Timestamp createdAt;
    private Timestamp editedAt;

    /** Human-readable timestamps */
    private String timeAgo;        // from createdAt
    private String editedTimeAgo;  // from editedAt

    /** Channel name used for display */
    private String channelName;

    /** Children replies – nested structure */
    private List<CommentBean> replies = new ArrayList<>();

    /** Total count of all nested replies (level 1 + level 2) */
    private Integer totalReplyCount = 0;

    /** Total likes for this comment (reaction = 0) */
    private int likeCount;

    /** Total unlikes/dislikes for this comment (reaction = 1) */
    private int dislikeCount;

    /** Whether current channel has liked this comment */
    private boolean likedByCurrentChannel;

    /** Whether current channel has unliked this comment */
    private boolean dislikedByCurrentChannel;

    /**
     * Recursively calculate total count of all nested replies
     * @return total number of replies at all levels
     */
    public int calculateTotalReplyCount() {
        if (replies == null || replies.isEmpty()) {
            return 0;
        }

        int count = replies.size(); // direct replies

        for (CommentBean reply : replies) {
            count += reply.calculateTotalReplyCount();
        }
        return count;
    }
}
