package Model;
import java.sql.Timestamp;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class SubscriptionBean {

	private int subscriptionId;
	private int userId;
	private int channelId;
	private Timestamp createdAt;
	private String channelName;
	private String userName;
}
