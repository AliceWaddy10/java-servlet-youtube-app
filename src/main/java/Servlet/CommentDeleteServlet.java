package Servlet;

import Repository.CommentRepository;
import Model.UsersBean;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/comment-delete")
public class CommentDeleteServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final CommentRepository commentRepo = new CommentRepository();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginUser = (session == null)
                ? null
                : (UsersBean) session.getAttribute("loginuser");

        String returnUrl = request.getParameter("returnUrl");
        if (returnUrl == null || returnUrl.isEmpty()) {
            returnUrl = request.getContextPath() + "/user";
        }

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

        String commentIdStr = request.getParameter("commentId");
        if (commentIdStr == null || commentIdStr.trim().isEmpty()) {
            response.sendRedirect(returnUrl);
            return;
        }

        int commentId;
        try {
            commentId = Integer.parseInt(commentIdStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(returnUrl);
            return;
        }

        // This method checks channel ownership inside the DELETE query
        commentRepo.deleteComment(commentId, currentChannelId);

        response.sendRedirect(returnUrl);
    }
}
