package Model;

import java.sql.Timestamp;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class NotificationBean {
    private int id;
    private int userId;
    private int videoId;
    private Timestamp createdAt;
    private boolean read;

    // for display
    private String videoTitle;
    private String channelName;
    private byte[] thumbnail;
    private String timeAgo;   // e.g. "3 days ago"
}
