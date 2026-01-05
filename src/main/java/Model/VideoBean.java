package Model;

import java.sql.Timestamp;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class VideoBean {

    private int id;
    private int channelId;
    private String title;
    private String description;
    private byte[] videoFile;
    private Timestamp createdAt;
    private int view;
    private boolean status;
    private int categoryId;
    private byte[] thumbnail;

    private String channelName;  // channel.name
    private String timeAgo;      // "11 months ago"
    private Integer durationSeconds;

    // reaction counts
    private Integer likeCount;
    private Integer dislikeCount;

    // SOFT DELETE FIELDS
    private boolean deleted;       // maps to is_delete column
    private Timestamp deletedAt;   // when moved to "recently deleted"

    public String getDurationLabel() {
        if (durationSeconds == null || durationSeconds <= 0) {
            return "0:00";
        }

        int total = durationSeconds;
        int hours = total / 3600;
        int minutes = (total % 3600) / 60;
        int seconds = total % 60;

        if (hours > 0) {
            return String.format("%d:%02d:%02d", hours, minutes, seconds);
        } else {
            return String.format("%d:%02d", minutes, seconds);
        }
    }
}
