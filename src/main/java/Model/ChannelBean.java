package Model;

import java.sql.Timestamp;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class ChannelBean {

	private int id;
	private int userId;
	private byte[] profile;
	private String name;
	private String description;
	private Timestamp createdAt;
	private boolean isBan;
	private String ownerName;
	private boolean isDeactivate;
}
