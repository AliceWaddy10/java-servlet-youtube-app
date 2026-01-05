package Servlet;

import Model.VideoReactionBean;
import Model.VideoBean;
import Model.UsersBean;
import Model.SubscriptionBean;
import Repository.VideoReactionRepository;
import Repository.VideoRepository;
import Repository.SubscriptionRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Collections;
import java.util.List;

@WebServlet("/video-reaction-list")
public class VideoReactionListServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final VideoReactionRepository reactionRepo = new VideoReactionRepository();
    private final VideoRepository videoRepo = new VideoRepository();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // get logged in user (optional – we don't force login here)
        UsersBean loginUser =
                (UsersBean) request.getSession().getAttribute("loginuser");

        if (loginUser != null) {
            int userId = loginUser.getUserId();

            // subscriptions for sidebar
            SubscriptionRepository subRepo = new SubscriptionRepository();
            List<SubscriptionBean> subs = subRepo.getSubscriptionsByUser(userId);
            request.setAttribute("subs", subs);

            // current user for header/sidebar
            request.setAttribute("loginuser", loginUser);
        }

        String videoIdStr = request.getParameter("videoId");

        // CASE 1: no videoId -> show empty page instead of 400
        if (videoIdStr == null || videoIdStr.isEmpty()) {
            request.setAttribute("video", null);
            request.setAttribute("videoId", null);
            request.setAttribute("reactions", Collections.emptyList());
            request.setAttribute("likeCount", 0);
            request.setAttribute("dislikeCount", 0);

            request.getRequestDispatcher("reaction-list.jsp")
                   .forward(request, response);
            return;
        }

        // CASE 2: videoId is provided
        int videoId;
        try {
            videoId = Integer.parseInt(videoIdStr);
        } catch (NumberFormatException e) {
            // invalid number -> show empty page with message
            request.setAttribute("video", null);
            request.setAttribute("videoId", null);
            request.setAttribute("reactions", Collections.emptyList());
            request.setAttribute("likeCount", 0);
            request.setAttribute("dislikeCount", 0);
            request.setAttribute("error", "Invalid videoId parameter.");

            request.getRequestDispatcher("reaction-list.jsp")
                   .forward(request, response);
            return;
        }

        try {
            // get video info (for header)
            VideoBean video = videoRepo.getVideoById(videoId);

            // all reactions for this video
            List<VideoReactionBean> reactions = reactionRepo.findByVideo(videoId);

            // counts
            int likeCount = reactionRepo.countLikes(videoId);
            int dislikeCount = reactionRepo.countDislikes(videoId);

            request.setAttribute("video", video);
            request.setAttribute("videoId", videoId);
            request.setAttribute("reactions", reactions);
            request.setAttribute("likeCount", likeCount);
            request.setAttribute("dislikeCount", dislikeCount);

            request.getRequestDispatcher("reaction-list.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
