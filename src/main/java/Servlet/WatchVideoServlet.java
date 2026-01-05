package Servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.UsersBean;
import Model.VideoBean;
import Model.ChannelBean;
import Model.VideoReactionBean;
import Model.CommentBean;

import Repository.VideoRepository;
import Repository.ChannelRepository;
import Repository.SubscriptionRepository;
import Repository.SaveVideoRepository;
import Repository.HistoryRepository;
import Repository.VideoReactionRepository;
import Repository.CommentRepository;

@WebServlet("/watch")
public class WatchVideoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/video-list");
            return;
        }

        int id;
        try {
            id = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/video-list");
            return;
        }

        HttpSession session = request.getSession(true);
        UsersBean loginUser = (UsersBean) session.getAttribute("loginuser");

        VideoRepository videoRepo = new VideoRepository();

        // =============================
        // VIEW COUNT PER SESSION
        // =============================
        @SuppressWarnings("unchecked")
        Set<Integer> viewedVideos =
                (Set<Integer>) session.getAttribute("viewedVideos");
        if (viewedVideos == null) {
            viewedVideos = new HashSet<>();
            session.setAttribute("viewedVideos", viewedVideos);
        }
        if (!viewedVideos.contains(id)) {
            videoRepo.incrementViewCount(id);
            viewedVideos.add(id);
        }

        VideoBean video = videoRepo.getVideoById(id);
        if (video == null) {
            response.sendRedirect(request.getContextPath() + "/video-list");
            return;
        }

        // =============================
        // HISTORY + RESUME POSITION
        // =============================
        Integer lastPositionSeconds = null;
        if (loginUser != null) {
            HistoryRepository historyRepo = new HistoryRepository();

            // Assumes HistoryRepository.getLastPositionSeconds uses table "history"
            lastPositionSeconds =
                    historyRepo.getLastPositionSeconds(loginUser.getUserId(), id);

            // Update or insert history row with the last known position
            historyRepo.addOrUpdateWatch(loginUser.getUserId(), id, lastPositionSeconds);
        }

        ChannelRepository chRepo = new ChannelRepository();
        ChannelBean channel = chRepo.getChannelById(video.getChannelId());

        // =============================
        // BLOCK OTHER USERS IF CHANNEL DEACTIVATED
        // =============================
        if (channel != null && channel.isDeactivate()) {
            boolean isOwner = (loginUser != null &&
                               channel.getUserId() == loginUser.getUserId());
            if (!isOwner) {
                // other users (or guests) can't watch deactivated channel videos
                response.sendRedirect(request.getContextPath()
                        + "/user?msg=This+channel+is+not+available");
                return;
            }
        }

        SubscriptionRepository subRepo = new SubscriptionRepository();
        int subCount = subRepo.countSubscribers(video.getChannelId());

        boolean subscribed = false;
        boolean isOwner = false;
        boolean saved = false;

        if (loginUser != null && channel != null) {
            isOwner = (channel.getUserId() == loginUser.getUserId());
            if (!isOwner) {
                subscribed = subRepo.isSubscribed(loginUser.getUserId(),
                                                  video.getChannelId());
            }

            SaveVideoRepository saveRepo = new SaveVideoRepository();
            saved = saveRepo.isSaved(loginUser.getUserId(), video.getId());
        }

        // =============================
        // REACTIONS (LIKE / DISLIKE)
        // =============================
        int likeCount = 0;
        int dislikeCount = 0;
        Integer userReaction = null;  // null = no reaction, 0 = like, 1 = dislike

        try {
            VideoReactionRepository reactionRepo = new VideoReactionRepository();

            likeCount = reactionRepo.countLikes(id);
            dislikeCount = reactionRepo.countDislikes(id);

            if (loginUser != null) {
                VideoReactionBean vr =
                        reactionRepo.findByUserAndVideo(loginUser.getUserId(), id);
                if (vr != null) {
                    // Assuming vr.isRaction() == true means dislike
                    userReaction = vr.isRaction() ? 1 : 0;
                }
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }

        // =============================
        // RELATED VIDEOS + NEXT/PREV
        // =============================
        List<VideoBean> allVideos = videoRepo.getAllVideos();
        List<VideoBean> related = new ArrayList<>(allVideos);
        related.removeIf(v -> v.getId() == id);

        Integer nextVideoId = null;
        Integer prevVideoId = null;
        int index = -1;
        for (int i = 0; i < allVideos.size(); i++) {
            if (allVideos.get(i).getId() == id) {
                index = i;
                break;
            }
        }
        if (index != -1 && allVideos.size() > 1) {
            int size = allVideos.size();
            prevVideoId = allVideos.get((index - 1 + size) % size).getId();
            nextVideoId = allVideos.get((index + 1) % size).getId();
        }

        // ===============================
        // COMMENTS (ROOT + NESTED)
        // ===============================
        CommentRepository commentRepo = new CommentRepository();

        Integer currentChannelId = null;
        if (loginUser != null) {
            currentChannelId = (Integer) session.getAttribute("currentChannelId");
        }

        List<CommentBean> comments = commentRepo.getCommentsByVideo(id, currentChannelId);
        request.setAttribute("comments", comments);

        // =============================
        // CHANNEL SWITCHER DATA (myChannels)
        // =============================
        if (loginUser != null && loginUser.getRoleId() == 2) {
            List<ChannelBean> myChannels =
                    chRepo.getChannelsByUser(loginUser.getUserId());
            request.setAttribute("myChannels", myChannels);
        } else {
            request.setAttribute("myChannels", null);
        }
        // always expose currentChannelId
        request.setAttribute("currentChannelId", currentChannelId);

        // =============================
        // ATTRIBUTES FOR JSP
        // =============================
        request.setAttribute("video", video);
        request.setAttribute("relatedVideos", related);
        request.setAttribute("channel", channel);
        request.setAttribute("subCount", subCount);
        request.setAttribute("subscribed", subscribed);
        request.setAttribute("isOwner", isOwner);
        request.setAttribute("loginuser", loginUser);
        request.setAttribute("saved", saved);
        request.setAttribute("nextVideoId", nextVideoId);
        request.setAttribute("prevVideoId", prevVideoId);

        request.setAttribute("lastPositionSeconds", lastPositionSeconds);

        request.setAttribute("likeCount", likeCount);
        request.setAttribute("dislikeCount", dislikeCount);
        request.setAttribute("userReaction", userReaction);

        request.getRequestDispatcher("watch.jsp").forward(request, response);
    }

    // This is what updates last_position_seconds
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        UsersBean loginUser = (UsersBean) session.getAttribute("loginuser");
        if (loginUser == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        String idStr = request.getParameter("id");
        String posStr = request.getParameter("lastPositionSeconds");

        if (idStr == null || idStr.isEmpty()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        int videoId;
        try {
            videoId = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        Integer position = null;
        if (posStr != null && !posStr.trim().isEmpty()) {
            try {
                position = Integer.parseInt(posStr.trim());
            } catch (NumberFormatException ignore) {
                // keep position as null if invalid
            }
        }

        HistoryRepository historyRepo = new HistoryRepository();
        historyRepo.addOrUpdateWatch(loginUser.getUserId(), videoId, position);

        response.setStatus(HttpServletResponse.SC_NO_CONTENT);
    }
}
