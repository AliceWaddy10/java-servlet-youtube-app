package Servlet;

import java.io.IOException;
import java.time.LocalDate;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.UsersBean;
import Model.ChannelBean;
import Model.VideoBean;
import Model.CategoryBean;
import Repository.UserRepository;
import Repository.ChannelRepository;
import Repository.VideoRepository;
import Repository.CategoryRepository;
import Repository.VideoReactionRepository;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AdminServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        UsersBean loginUser = (UsersBean) request.getSession().getAttribute("loginuser");
        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        if (loginUser.getRoleId() != 1) {
            response.getWriter().println("403 - You are not allowed to access admin page.");
            return;
        }

        UserRepository userRepo = new UserRepository();
        ChannelRepository channelRepo = new ChannelRepository();
        VideoRepository videoRepo = new VideoRepository();
        CategoryRepository categoryRepo = new CategoryRepository();
        VideoReactionRepository reactionRepo = new VideoReactionRepository(); // unused but kept

        List<UsersBean> users = userRepo.getAllUsers();
        List<ChannelBean> channels = channelRepo.getAllChannels();
        List<VideoBean> videos = videoRepo.getAllVideos();
        List<CategoryBean> categories = categoryRepo.getAllCategories();

        request.setAttribute("users", users);
        request.setAttribute("channels", channels);
        request.setAttribute("videos", videos);
        request.setAttribute("categories", categories);

        // =========================================================
        // BUILD 28-DAY CHART DATA (USERS / CHANNELS / VIDEOS)
        // =========================================================
        final int days = 28;
        LocalDate today = LocalDate.now();
        DateTimeFormatter labelFmt = DateTimeFormatter.ofPattern("MMM d");
        ZoneId zone = ZoneId.systemDefault();

        StringBuilder labelsSb = new StringBuilder();
        StringBuilder userCountsSb = new StringBuilder();
        StringBuilder channelCountsSb = new StringBuilder();
        StringBuilder videoCountsSb = new StringBuilder();

        for (int i = days - 1; i >= 0; i--) {
            LocalDate day = today.minusDays(i);

            // ----- label -----
            if (labelsSb.length() > 0) labelsSb.append(", ");
            labelsSb.append("\"").append(day.format(labelFmt)).append("\"");

            // ----- users registered on this day -----
            int userCount = 0;
            if (users != null) {
                for (UsersBean u : users) {
                    if (u.getCreateAt() == null) continue;
                    LocalDate createdDate = u.getCreateAt().toInstant()
                            .atZone(zone)
                            .toLocalDate();
                    if (createdDate.equals(day)) userCount++;
                }
            }

            // ----- channels created on this day -----
            int channelCount = 0;
            if (channels != null) {
                for (ChannelBean c : channels) {
                    if (c.getCreatedAt() == null) continue;
                    LocalDate createdDate = c.getCreatedAt().toInstant()
                            .atZone(zone)
                            .toLocalDate();
                    if (createdDate.equals(day)) channelCount++;
                }
            }

            // ----- videos uploaded on this day -----
            int videoCount = 0;
            if (videos != null) {
                for (VideoBean v : videos) {
                    if (v.getCreatedAt() == null) continue;
                    LocalDate createdDate = v.getCreatedAt().toInstant()
                            .atZone(zone)
                            .toLocalDate();
                    if (createdDate.equals(day)) videoCount++;
                }
            }

            // append counts
            if (userCountsSb.length() > 0) userCountsSb.append(", ");
            userCountsSb.append(userCount);

            if (channelCountsSb.length() > 0) channelCountsSb.append(", ");
            channelCountsSb.append(channelCount);

            if (videoCountsSb.length() > 0) videoCountsSb.append(", ");
            videoCountsSb.append(videoCount);
        }

        // expose to JSP
        request.setAttribute("chartLabels28", labelsSb.toString());
        request.setAttribute("userCounts28", userCountsSb.toString());
        request.setAttribute("channelCounts28", channelCountsSb.toString());
        request.setAttribute("videoCounts28", videoCountsSb.toString());

        Object msg = request.getSession().getAttribute("msg");
        if (msg != null) {
            request.setAttribute("msg", msg.toString());
            request.getSession().removeAttribute("msg");
        }

        request.getRequestDispatcher("admin-dashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        UsersBean loginUser = (UsersBean) request.getSession().getAttribute("loginuser");
        if (loginUser == null || loginUser.getRoleId() != 1) {
            response.getWriter().println("403 - You are not allowed to access admin page.");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/admin");
            return;
        }

        // USER BAN / UNBAN
        if ("toggleBan".equals(action)) {
            String userIdStr = request.getParameter("userId");
            String banStr    = request.getParameter("ban");

            try {
                int userId = Integer.parseInt(userIdStr);
                boolean ban = Boolean.parseBoolean(banStr);

                UserRepository userRepo = new UserRepository();
                int row = userRepo.updateBan(userId, ban);

                if (row > 0) {
                    request.getSession().setAttribute("msg",
                            ban ? "User has been banned." : "User has been unbanned.");
                } else {
                    request.getSession().setAttribute("msg", "Failed to update user ban status.");
                }
            } catch (NumberFormatException e) {
                request.getSession().setAttribute("msg", "Invalid user ID.");
            }

            response.sendRedirect(request.getContextPath() + "/admin");
            return;
        }

        // CHANNEL BAN / UNBAN
        if ("toggleChannelBan".equals(action)) {
            int channelId = Integer.parseInt(request.getParameter("channelId"));
            boolean ban   = Boolean.parseBoolean(request.getParameter("ban"));

            ChannelRepository channelRepo = new ChannelRepository();
            channelRepo.updateBan(channelId, ban);
            request.getSession().setAttribute("msg",
                ban ? "Channel has been banned." : "Channel has been unbanned.");
            response.sendRedirect(request.getContextPath() + "/admin/channels");
            return;
        }

        // default: just reload dashboard
        response.sendRedirect(request.getContextPath() + "/admin");
    }
}
