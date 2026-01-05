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
import Model.NotificationBean;

import Repository.VideoRepository;
import Repository.CategoryRepository;
import Repository.SubscriptionRepository;
import Repository.VideoReactionRepository;
import Repository.NotificationRepository;

@WebServlet("/trending")
public class TrendingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final VideoRepository videoRepo               = new VideoRepository();
    private final CategoryRepository categoryRepo         = new CategoryRepository();
    private final VideoReactionRepository reactionRepo    = new VideoReactionRepository();
    private final SubscriptionRepository subRepo          = new SubscriptionRepository();
    private final NotificationRepository notificationRepo = new NotificationRepository();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // ---- auth check ----
        HttpSession session = request.getSession(false);
        UsersBean loginuser = (session != null)
                ? (UsersBean) session.getAttribute("loginuser")
                : null;

        if (loginuser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        request.setAttribute("loginuser", loginuser);

        // ---- categories (chips bar) ----
        List<CategoryBean> categories = categoryRepo.getAllCategories();
        if (categories == null) {
            categories = new ArrayList<>();
        }
        request.setAttribute("categories", categories);
        request.setAttribute("selectedCategoryId", 0); // "All" selected

        // ---- trending videos (view >= 20) ----
        int minViews   = 20;  // minimum views to be considered trending
        int maxResults = 50;  // max videos to show

        List<VideoBean> videos = videoRepo.getTrendingVideos(minViews, maxResults);
        if (videos == null) {
            videos = new ArrayList<>();
        }

        // attach like count to each video
        for (VideoBean v : videos) {
            try {
                int likeCount = reactionRepo.countLikes(v.getId());
                v.setLikeCount(likeCount);
            } catch (SQLException e) {
                // fallback so JSP doesn’t break
                v.setLikeCount(0);
                e.printStackTrace();
            }
        }
        request.setAttribute("videos", videos);

        // ---- subscriptions & notifications (for header/sidebar) ----
        int userId = loginuser.getUserId();

        List<SubscriptionBean> subs = subRepo.getSubscriptionsByUser(userId);
        if (subs == null) {
            subs = new ArrayList<>();
        }
        request.setAttribute("subs", subs);

        int unreadCount = notificationRepo.countUnread(userId);
        request.setAttribute("unreadCount", unreadCount);

        List<NotificationBean> notifications =
                notificationRepo.getNotificationsByUser(userId);
        if (notifications == null) {
            notifications = new ArrayList<>();
        }
        request.setAttribute("notifications", notifications);

        // ---- page title for video-list.jsp ----
        request.setAttribute("pageTitle", "Trending");

        // forward to the shared video list page
        // adjust the path if your JSP is in /WEB-INF or another folder
        request.getRequestDispatcher("video-list.jsp")
               .forward(request, response);
    }
}
