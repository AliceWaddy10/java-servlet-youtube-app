// util/TimeAgoUtil.java
package util;

import java.sql.Timestamp;
import java.time.Duration;
import java.time.Instant;

public class TimeAgoUtil {

    public static String toTimeAgo(Timestamp ts) {
        if (ts == null) return "";

        Instant created = ts.toInstant();
        Instant now = Instant.now();
        Duration d = Duration.between(created, now);

        long seconds = d.getSeconds();
        long minutes = seconds / 60;
        long hours   = minutes / 60;
        long days    = hours / 24;
        long months  = days / 30;
        long years   = days / 365;

        if (years > 0) {
            return years == 1 ? "1 year ago" : years + " years ago";
        } else if (months > 0) {
            return months == 1 ? "1 month ago" : months + " months ago";
        } else if (days > 0) {
            return days == 1 ? "1 day ago" : days + " days ago";
        } else if (hours > 0) {
            return hours == 1 ? "1 hour ago" : hours + " hours ago";
        } else if (minutes > 0) {
            return minutes == 1 ? "1 minute ago" : minutes + " minutes ago";
        } else {
            return "just now";
        }
    }
}
