package Servlet;

import java.io.IOException;
import java.io.OutputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Repository.DBConnection;

@WebServlet("/user/profile-image")
public class UserProfileImageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing id");
            return;
        }

        int userId;
        try {
            userId = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid id");
            return;
        }

        String sql = "SELECT profile FROM users WHERE user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if (con == null) {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                                   "DB connection is null");
                return;
            }

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    byte[] img = rs.getBytes("profile");

                    // Debug (optional): print length of profile blob
                    // System.out.println("Profile size for user " + userId +
                    //                    ": " + (img == null ? 0 : img.length));

                    if (img != null && img.length > 0) {
                        // If you store PNGs or other types, add a content_type
                        // column and use that instead of hardcoding JPEG.
                        response.setContentType("image/jpeg");
                        response.setContentLength(img.length);

                        try (OutputStream os = response.getOutputStream()) {
                            os.write(img);
                        }
                        return;
                    }
                }
            }

            // No profile image for this user: 404 so <img onerror="..."> will handle it
            response.sendError(HttpServletResponse.SC_NOT_FOUND);

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Error loading profile image", e);
        }
    }
}
