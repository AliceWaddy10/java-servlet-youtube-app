package Servlet;

import Model.UsersBean;
import Model.VideoBean;
import Model.VideoReactionBean;
import Model.NotificationChannelBean;
import Repository.VideoReactionRepository;
import Repository.VideoRepository;
import Repository.NotificationChannelRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@SuppressWarnings("serial")
@WebServlet("/user/video-reaction")
public class VideoReactionServlet extends HttpServlet {

    private final VideoReactionRepository repo = new VideoReactionRepository();
    private final VideoRepository videoRepo = new VideoRepository();
    private final NotificationChannelRepository notificationRepo =
            new NotificationChannelRepository();

    // -------- allow GET as well (fixes 405) --------
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginuser = (session != null)
                ? (UsersBean) session.getAttribute("loginuser") : null;

        if (loginuser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int userId = loginuser.getUserId();

        String videoIdParam = request.getParameter("videoId");
        String reactionParam = request.getParameter("reaction"); // "0" or "1"
        String returnUrl = request.getParameter("returnUrl");

        if (videoIdParam == null || videoIdParam.isEmpty()) {
            if (returnUrl == null || returnUrl.isEmpty()) {
                returnUrl = request.getContextPath() + "/user";
            }
            response.sendRedirect(returnUrl);
            return;
        }

        int videoId;
        try {
            videoId = Integer.parseInt(videoIdParam);
        } catch (NumberFormatException e) {
            if (returnUrl == null || returnUrl.isEmpty()) {
                returnUrl = request.getContextPath() + "/user";
            }
            response.sendRedirect(returnUrl);
            return;
        }

        // false => 0 => like, true => 1 => dislike (same as your code)
        boolean reaction = "1".equals(reactionParam);

        try {
            // toggle like/dislike
            repo.toggleReaction(userId, videoId, reaction);

            // create notification only for LIKE (reaction = 0)
            if (!reaction) {
                VideoBean video = videoRepo.getVideoById(videoId);
                if (video != null) {
                    int ownerChannelId = video.getChannelId();

                    // OPTIONAL: avoid notifying if the liker is the same user/channel
                    NotificationChannelBean n = new NotificationChannelBean();
                    n.setChannelId(ownerChannelId);      // channel that receives notification
                    n.setActorUserId(userId);            // who liked
                    n.setType("VIDEO_LIKE");
                    n.setVideoId(videoId);

                    notificationRepo.addNotification(n);
                }
            }

        } catch (SQLException e) {
            throw new ServletException(e);
        }

        if (returnUrl == null || returnUrl.isEmpty()) {
            returnUrl = request.getContextPath() + "/watch?id=" + videoId;
        }
        response.sendRedirect(returnUrl);
    }
}
