package Model;

import java.sql.Timestamp;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class HistoryBean {
    private int historyId;
    private int userId;
    private int videoId;
    private Timestamp watchedAt;
    private Integer lastPositionSeconds;

    // optional extra fields when joining
    private String videoTitle;
    private String channelName;
    private String timeAgo; // e.g. "2 hours ago"
}
