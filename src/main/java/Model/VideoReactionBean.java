package Model;

import java.sql.Timestamp;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class VideoReactionBean {

	private int userId;
	private int videoId;
	private boolean raction;
	private Timestamp createdAt;
	
}
