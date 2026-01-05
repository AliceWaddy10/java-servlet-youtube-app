package Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import Model.RoleBean;

public class RoleRepository {

	public List<RoleBean> getAllRole() {
		Connection con = DBConnection.getConnection();
		List<RoleBean> role = new ArrayList<>();
		
		String sql = "SELECT * FROM role";
		try {
			PreparedStatement ps = con.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();
			
			RoleBean rb = new RoleBean();
			while (rs.next()) {
				rb.setId(rs.getInt("id"));
				rb.setName(rs.getString("name"));
				role.add(rb);
			}
			
			
		} catch (SQLException e) {
			System.out.println("role list error : "+e.getMessage());
		}
		
		return role;
		
	}
	
	public List<RoleBean> getById(int roleId) {
		
		Connection con = DBConnection.getConnection();
		List<RoleBean> role = new ArrayList<>();
		String sql = "select * from role where id=?";
		
		try {
			PreparedStatement ps = con.prepareStatement(sql);
			RoleBean rb = new RoleBean();
			ps.setInt(1, roleId);
			
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				rb.setId(rs.getInt("id"));
				rb.setName(rs.getString("name"));
				role.add(rb);
			}
		} catch (SQLException e) {
			System.out.println("Role by Id error :"+e.getMessage());
		}
		
		
		return role;
	}
}
