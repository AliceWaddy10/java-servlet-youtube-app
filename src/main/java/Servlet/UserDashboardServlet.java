package Servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.UsersBean;
import Model.VideoBean;
import Model.CategoryBean;
import Model.SubscriptionBean;
import Model.ChannelBean;
import Model.NotificationBean;

import Repository.VideoRepository;
import Repository.CategoryRepository;
import Repository.SubscriptionRepository;
import Repository.VideoReactionRepository;
import Repository.ChannelRepository;
import Repository.NotificationRepository;

@WebServlet("/user")
public class UserDashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final CategoryRepository categoryRepo         = new CategoryRepository();
    private final VideoRepository videoRepo               = new VideoRepository();
    private final VideoReactionRepository reactionRepo    = new VideoReactionRepository();
    private final SubscriptionRepository subRepo          = new SubscriptionRepository();
    private final ChannelRepository channelRepo           = new ChannelRepository();
    private final NotificationRepository notificationRepo = new NotificationRepository();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginuser = (session != null)
                ? (UsersBean) session.getAttribute("loginuser")
                : null;
        request.setAttribute("loginuser", loginuser);

        // ==== NEW: pick up welcomeBackName for modal ====
        if (session != null) {
            Object wbObj = session.getAttribute("welcomeBackName");
            if (wbObj != null) {
                request.setAttribute("welcomeBackName", wbObj.toString());
                session.removeAttribute("welcomeBackName");
            }
        }
        // =================================================

        // ==========================
        // CHANNELS FOR HEADER
        // ==========================
        List<ChannelBean> myChannels = new ArrayList<>();
        ChannelBean currentChannel   = null;

        if (loginuser != null && loginuser.getRoleId() == 2) {
            int userId = loginuser.getUserId();

            // All channels owned by this user
            myChannels = channelRepo.getChannelsByUserId(userId);
            if (myChannels == null) myChannels = new ArrayList<>();

            // Current channel is stored in session
            currentChannel = (session != null)
                    ? (ChannelBean) session.getAttribute("currentChannel")
                    : null;

            // If nothing selected yet but user has channels, select first one
            if (currentChannel == null && !myChannels.isEmpty()) {
                currentChannel = myChannels.get(0);

                if (session == null) {
                    session = request.getSession(true);
                }
                session.setAttribute("currentChannel", currentChannel);
                session.setAttribute("currentChannelId", currentChannel.getId());
            }
        }

        request.setAttribute("myChannels", myChannels);
        request.setAttribute("currentChannel", currentChannel);

        // ... rest of your existing method (categories, videos, subs, notifications, msg) ...
        // (unchanged)
        // ------------------- CATEGORIES -------------------
        List<CategoryBean> categories = categoryRepo.getAllCategories();
        if (categories == null) categories = new ArrayList<>();
        request.setAttribute("categories", categories);

        int selectedCategoryId = 0;
        String catIdStr = request.getParameter("categoryId");
        if (catIdStr != null && !catIdStr.isEmpty()) {
            try {
                selectedCategoryId = Integer.parseInt(catIdStr);
            } catch (NumberFormatException ignore) {}
        }
        request.setAttribute("selectedCategoryId", selectedCategoryId);

        // ------------------- VIDEOS -------------------
        List<VideoBean> videos = (selectedCategoryId == 0)
                ? videoRepo.getAllVideos()
                : videoRepo.getVideosByCategory(selectedCategoryId);
        if (videos == null) videos = new ArrayList<>();

        for (VideoBean v : videos) {
            try {
                v.setLikeCount(reactionRepo.countLikes(v.getId()));
            } catch (SQLException e) {
                v.setLikeCount(0);
                e.printStackTrace();
            }
        }
        request.setAttribute("videos", videos);

        // ------------------- SUBS & NOTIFICATIONS -------------------
        if (loginuser != null) {
            int userId = loginuser.getUserId();

            List<SubscriptionBean> subs = subRepo.getSubscriptionsByUser(userId);
            if (subs == null) subs = new ArrayList<>();
            request.setAttribute("subs", subs);

            int unread = notificationRepo.countUnread(userId);
            request.setAttribute("unreadCount", unread);

            List<NotificationBean> notifications =
                    notificationRepo.getNotificationsByUser(userId);
            if (notifications == null) notifications = new ArrayList<>();
            request.setAttribute("notifications", notifications);

        } else {
            request.setAttribute("subs", new ArrayList<SubscriptionBean>());
            request.setAttribute("unreadCount", 0);
            request.setAttribute("notifications", new ArrayList<NotificationBean>());
        }

        String msg = request.getParameter("msg");
        if (msg != null && !msg.isEmpty()) {
            request.setAttribute("msg", msg);
        }

        request.getRequestDispatcher("user-dashboard.jsp").forward(request, response);
    }
}
