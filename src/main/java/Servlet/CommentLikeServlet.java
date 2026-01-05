package Servlet;

import java.io.IOException;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.CommentBean;
import Model.NotificationChannelBean;
import Model.UsersBean;
import Repository.CommentReactionRepository;
import Repository.CommentRepository;
import Repository.NotificationChannelRepository;

@WebServlet("/comment-like")
public class CommentLikeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final CommentReactionRepository reactionRepo = new CommentReactionRepository();
    private final CommentRepository commentRepo = new CommentRepository();
    private final NotificationChannelRepository notificationRepo =
            new NotificationChannelRepository();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginUser = (session == null)
                ? null
                : (UsersBean) session.getAttribute("loginuser");

        // must be logged in
        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // current selected channel (who is liking the comment)
        Integer currentChannelId =
                (Integer) (session == null ? null : session.getAttribute("currentChannelId"));
        if (currentChannelId == null) {
            // user has no channel selected
            response.sendRedirect(request.getContextPath() + "/user/channel");
            return;
        }

        String commentIdStr = request.getParameter("commentId");
        String action       = request.getParameter("action");
        String returnUrl    = request.getParameter("returnUrl");

        if (commentIdStr == null || commentIdStr.isEmpty()) {
            response.sendRedirect(
                    returnUrl != null && !returnUrl.isEmpty()
                            ? returnUrl
                            : request.getContextPath() + "/user");
            return;
        }

        int commentId;
        try {
            commentId = Integer.parseInt(commentIdStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(
                    returnUrl != null && !returnUrl.isEmpty()
                            ? returnUrl
                            : request.getContextPath() + "/user");
            return;
        }

        // ==========================
        // HANDLE REACTION
        // ==========================
        // action: like / unlike / remove
        if ("remove".equalsIgnoreCase(action)) {
            reactionRepo.removeReaction(commentId, currentChannelId);

        } else if ("unlike".equalsIgnoreCase(action)) {
            // 1 = unlike / dislike
            reactionRepo.setReaction(commentId, currentChannelId, 1);

        } else {
            // default: 0 = like
            reactionRepo.setReaction(commentId, currentChannelId, 0);

            // ==========================
            // CREATE NOTIFICATION (COMMENT_LIKE)
            // ==========================
            CommentBean comment = commentRepo.findById(commentId);
            if (comment != null
                    && comment.getChannelId() != null
                    && !comment.getChannelId().equals(currentChannelId)) {

                NotificationChannelBean n = new NotificationChannelBean();
                n.setChannelId(comment.getChannelId());         // channel that owns the comment
                n.setActorUserId(loginUser.getUserId());        // user who liked
                n.setActorChannelId(currentChannelId);          // channel who liked
                n.setType("COMMENT_LIKE");
                n.setVideoId(comment.getVideoId());
                n.setCommentId(commentId);

                notificationRepo.addNotification(n);
            }
        }

        if (returnUrl == null || returnUrl.isEmpty()) {
            returnUrl = request.getContextPath() + "/user";
        }
        response.sendRedirect(returnUrl);
    }
}
