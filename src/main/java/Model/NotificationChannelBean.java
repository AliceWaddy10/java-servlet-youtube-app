package Model;

import java.sql.Timestamp;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class NotificationChannelBean {

    private int id;
    private int channelId;            // owner channel

    private Integer actorUserId;      // who did it
    private Integer actorChannelId;

    private String type;              // SUBSCRIBE, VIDEO_LIKE, COMMENT, REPLY, COMMENT_LIKE

    private Integer videoId;
    private Integer commentId;

    private boolean read;
    private Timestamp createdAt;

    // For display
    private String actorName;         // channel name or user full name
    private String videoTitle;        // video title

    // ======== NEW: timeAgo computed from createdAt ========
    public String getTimeAgo() {
        if (createdAt == null) {
            return "";
        }

        long now = System.currentTimeMillis();
        long diffMillis = now - createdAt.getTime();

        if (diffMillis < 0) {
            // future timestamp, just show "Just now"
            return "Just now";
        }

        long seconds = diffMillis / 1000;
        if (seconds < 60) {
            return "Just now";
        }

        long minutes = seconds / 60;
        if (minutes < 60) {
            return minutes + " minute" + (minutes == 1 ? "" : "s") + " ago";
        }

        long hours = minutes / 60;
        if (hours < 24) {
            return hours + " hour" + (hours == 1 ? "" : "s") + " ago";
        }

        long days = hours / 24;
        if (days < 30) {
            return days + " day" + (days == 1 ? "" : "s") + " ago";
        }

        long months = days / 30;
        if (months < 12) {
            return months + " month" + (months == 1 ? "" : "s") + " ago";
        }

        long years = months / 12;
        return years + " year" + (years == 1 ? "" : "s") + " ago";
    }
}
