package Model;

import java.sql.Timestamp;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class UsersBean {

    private int userId;
    private int roleId;
    private byte[] profile;
    private String username;
    private String email;
    private String password;
    private String firstName;
    private String lastName;
    private Timestamp createAt;
    private boolean isBan;
    private String roleName;
    private boolean isDeactivate;
}
