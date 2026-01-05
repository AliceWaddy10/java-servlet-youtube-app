package Servlet;

import Model.CommentBean;
import Repository.CommentRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@SuppressWarnings("serial")
@WebServlet("/comment-update")
public class CommentUpdateServlet extends HttpServlet {

    private final CommentRepository commentRepo = new CommentRepository();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action    = request.getParameter("action");    // "edit" or "delete"
        String returnUrl = request.getParameter("returnUrl");
        String idStr     = request.getParameter("commentId");

        if (returnUrl == null || returnUrl.isBlank()) {
            returnUrl = request.getContextPath() + "/";       // fallback
        }

        int commentId;
        try {
            commentId = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(returnUrl);
            return;
        }

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // same attribute name as your JSP
        Integer currentChannelId =
                (Integer) session.getAttribute("currentChannelId");

        if (currentChannelId == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        if ("edit".equals(action)) {
            String newText = request.getParameter("comment");

            // only owner can edit
            CommentBean existing = commentRepo.findById(commentId);
            if (existing != null &&
                existing.getChannelId() != null &&
                existing.getChannelId().intValue() == currentChannelId.intValue()) {

                commentRepo.updateCommentText(commentId, newText); // sets edited_at = NOW()
            }

        } else if ("delete".equals(action)) {
            // repository checks channel_id = currentChannelId
            commentRepo.deleteComment(commentId, currentChannelId);
        }

        response.sendRedirect(returnUrl);
    }
}
