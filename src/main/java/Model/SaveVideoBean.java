package Model;

import java.sql.Timestamp;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class SaveVideoBean {

	private int userId;
	private int videoId;
	private Timestamp createdAt;
}
