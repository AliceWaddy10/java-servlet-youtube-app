package Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.UsersBean;
import Model.ChannelBean;
import Model.VideoBean;
import Model.NotificationChannelBean;
import Repository.ChannelRepository;
import Repository.VideoRepository;
import Repository.SubscriptionRepository;
import Repository.NotificationChannelRepository;

@WebServlet("/channel-dashboard")
public class ChannelDashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ChannelRepository chRepo = new ChannelRepository();
    private final SubscriptionRepository subRepo = new SubscriptionRepository();
    private final VideoRepository videoRepo = new VideoRepository();
    private final NotificationChannelRepository notiRepo = new NotificationChannelRepository();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginUser = (session == null)
                ? null
                : (UsersBean) session.getAttribute("loginuser");

        // must be logged in as creator (roleId == 2)
        if (loginUser == null || loginUser.getRoleId() != 2) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // ==== welcome back channel name (if reactivated) ====
        if (session != null) {
            Object wb = session.getAttribute("welcomeBackChannelName");
            if (wb != null) {
                request.setAttribute("welcomeBackChannelName", wb.toString());
                session.removeAttribute("welcomeBackChannelName");
            }
        }

        // --------- LOAD ALL USER CHANNELS FOR SWITCH MODAL ----------
        // This is what the header uses as ${myChannels}
        List<ChannelBean> myChannels = chRepo.getChannelsByUser(loginUser.getUserId());
        request.setAttribute("myChannels", myChannels);
        // ------------------------------------------------------------

        // determine current channel
        ChannelBean currentChannel =
                (session == null) ? null : (ChannelBean) session.getAttribute("currentChannel");

        String chIdParam = request.getParameter("channelId");
        if (chIdParam != null && !chIdParam.isEmpty()) {
            try {
                int chId = Integer.parseInt(chIdParam);
                ChannelBean chFromParam = chRepo.getChannelById(chId);
                if (chFromParam != null && chFromParam.getUserId() == loginUser.getUserId()) {
                    currentChannel = chFromParam;
                    session.setAttribute("currentChannel", currentChannel);
                    session.setAttribute("currentChannelId", currentChannel.getId());
                }
            } catch (NumberFormatException ignore) {
            }
        }

        if (currentChannel == null) {
            if (myChannels != null && !myChannels.isEmpty()) {
                currentChannel = myChannels.get(0);
                session.setAttribute("currentChannel", currentChannel);
                session.setAttribute("currentChannelId", currentChannel.getId());
            }
        }

        if (currentChannel == null) {
            response.sendRedirect(request.getContextPath() + "/user/channel");
            return;
        }

        // check if current channel is banned (used by dashboard JSP)
        boolean isBanned = currentChannel.isBan();   // or getBan() depending on your bean
        request.setAttribute("channelBanned", isBanned);

        int channelId = currentChannel.getId();

        int subscriberCount = subRepo.countSubscribers(channelId);
        List<VideoBean> videos = videoRepo.getVideosByChannel(channelId);

        int videoCount = 0;
        int totalViews = 0;
        int publicVideos = 0;
        int privateVideos = 0;

        if (videos != null) {
            videoCount = videos.size();
            for (VideoBean v : videos) {
                totalViews += v.getView();
                if (v.isStatus()) {
                    publicVideos++;
                } else {
                    privateVideos++;
                }
            }
        }

        int unreadNotificationCount = notiRepo.countUnreadByChannel(channelId);
        List<NotificationChannelBean> notifications =
                notiRepo.findByChannel(channelId);

        request.setAttribute("channel", currentChannel);
        request.setAttribute("subscriberCount", subscriberCount);
        request.setAttribute("videoCount", videoCount);
        request.setAttribute("totalViews", totalViews);
        request.setAttribute("publicVideos", publicVideos);
        request.setAttribute("privateVideos", privateVideos);
        request.setAttribute("videos", videos);

        request.setAttribute("unreadNotificationCount", unreadNotificationCount);
        request.setAttribute("notifications", notifications);

        request.setAttribute("currentChannel", currentChannel);

        request.getRequestDispatcher("/channel-dashboard.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
