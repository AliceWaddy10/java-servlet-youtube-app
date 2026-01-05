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

@WebServlet("/channel/profile")
public class ChannelProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Channel id is required.");
            return;
        }

        int channelId;
        try {
            channelId = Integer.parseInt(idStr.trim());
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid channel id.");
            return;
        }

        String sql = "SELECT profile FROM channel WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if (con == null) {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "DB connection failed.");
                return;
            }

            ps.setInt(1, channelId);

            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    // channel not found
                    response.sendError(HttpServletResponse.SC_NOT_FOUND);
                    return;
                }

                byte[] imgBytes = rs.getBytes("profile");

                if (imgBytes == null || imgBytes.length == 0) {
                    // no profile image stored for this channel
                    response.sendError(HttpServletResponse.SC_NOT_FOUND);
                    return;
                }

                // If you always store JPEG, this is okay.
                // If you store different formats, you should also store MIME type in DB.
                response.setContentType("image/jpeg");
                response.setContentLength(imgBytes.length);

                try (OutputStream os = response.getOutputStream()) {
                    os.write(imgBytes);
                    os.flush();
                }
            }

        } catch (Exception e) {
            System.out.println("ChannelProfileServlet error: " + e.getMessage());
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
