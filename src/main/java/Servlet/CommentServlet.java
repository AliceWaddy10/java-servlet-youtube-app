package Servlet;

import Model.CommentBean;
import Model.UsersBean;
import Model.VideoBean;
import Model.NotificationChannelBean;
import Repository.CommentRepository;
import Repository.VideoRepository;
import Repository.NotificationChannelRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/comment")
public class CommentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final CommentRepository commentRepo = new CommentRepository();
    private final VideoRepository videoRepo = new VideoRepository();
    private final NotificationChannelRepository notificationRepo =
            new NotificationChannelRepository();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginUser = (session == null)
                ? null
                : (UsersBean) session.getAttribute("loginuser");

        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Integer currentChannelId = (session == null)
                ? null
                : (Integer) session.getAttribute("currentChannelId");

        if (currentChannelId == null) {
            response.sendRedirect(request.getContextPath() + "/user/channel");
            return;
        }

        String text        = request.getParameter("comment");
        String videoIdStr  = request.getParameter("videoId");
        String parentIdStr = request.getParameter("parentId");
        String returnUrl   = request.getParameter("returnUrl");

        if (text == null || text.trim().isEmpty() || videoIdStr == null) {
            if (returnUrl == null || returnUrl.isEmpty()) {
                returnUrl = request.getContextPath() + "/user";
            }
            response.sendRedirect(returnUrl);
            return;
        }

        int videoId;
        try {
            videoId = Integer.parseInt(videoIdStr);
        } catch (NumberFormatException e) {
            if (returnUrl == null || returnUrl.isEmpty()) {
                returnUrl = request.getContextPath() + "/user";
            }
            response.sendRedirect(returnUrl);
            return;
        }

        // CREATE COMMENT
        CommentBean bean = new CommentBean();
        bean.setComment(text.trim());
        bean.setVideoId(videoId);
        bean.setChannelId(currentChannelId);

        if (parentIdStr != null && !parentIdStr.isEmpty()) {
            try {
                bean.setParentId(Integer.parseInt(parentIdStr));
            } catch (NumberFormatException ignore) { }
        }

        commentRepo.insert(bean);

        // CREATE NOTIFICATION
        VideoBean video = videoRepo.getVideoById(videoId);
        if (video != null) {
            int ownerChannelId = video.getChannelId();

            if (ownerChannelId != currentChannelId) {
                NotificationChannelBean n = new NotificationChannelBean();
                n.setChannelId(ownerChannelId);
                n.setActorUserId(loginUser.getUserId());
                n.setActorChannelId(currentChannelId);
                n.setType(bean.getParentId() == null ? "COMMENT" : "REPLY");
                n.setVideoId(videoId);
                notificationRepo.addNotification(n);
            }
        }

        if (returnUrl == null || returnUrl.isEmpty()) {
            returnUrl = request.getContextPath() + "/watch?id=" + videoIdStr;
        }
        response.sendRedirect(returnUrl);
    }
}
