package Servlet;

import Model.UsersBean;
import Model.VideoBean;
import Model.SubscriptionBean;
import Model.ChannelBean;
import Repository.VideoReactionRepository;
import Repository.SubscriptionRepository;
import Repository.ChannelRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/liked-videos")
public class LikedVideosServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final VideoReactionRepository reactionRepo = new VideoReactionRepository();
    private final ChannelRepository channelRepo = new ChannelRepository();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // get logged-in user
        UsersBean loginuser =
                (UsersBean) request.getSession().getAttribute("loginuser");
        if (loginuser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int userId = loginuser.getUserId();

        try {
            // 1) liked videos for this user
            List<VideoBean> likedVideos =
                    reactionRepo.findLikedVideosByUser(userId);
            request.setAttribute("likedVideos", likedVideos);

            // 2) subscriptions for sidebar.jsp
            SubscriptionRepository subRepo = new SubscriptionRepository();
            List<SubscriptionBean> subs = subRepo.getSubscriptionsByUser(userId);
            request.setAttribute("subs", subs);

            // 3) channels for header switch-channel modal (same as user-dashboard)
            if (loginuser.getRoleId() == 2) {  // only creators have channels
                List<ChannelBean> myChannels =
                        channelRepo.getChannelsByUserId(userId);
                request.setAttribute("myChannels", myChannels);
            }

            // 4) current user for header/sidebar
            request.setAttribute("loginuser", loginuser);

            // 5) forward to JSP
            request.getRequestDispatcher("liked-videos.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        UsersBean loginuser =
                (UsersBean) request.getSession().getAttribute("loginuser");
        if (loginuser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");

        if ("unlike".equals(action)) {
            String videoIdStr = request.getParameter("videoId");
            try {
                int videoId = Integer.parseInt(videoIdStr);
                // remove like/dislike reaction for this user + video
                reactionRepo.removeReaction(loginuser.getUserId(), videoId);
            } catch (NumberFormatException | SQLException e) {
                // you can log this if you want
                e.printStackTrace();
            }
        }

        // always go back to GET /liked-videos so the list refreshes
        response.sendRedirect(request.getContextPath() + "/liked-videos");
    }
}
