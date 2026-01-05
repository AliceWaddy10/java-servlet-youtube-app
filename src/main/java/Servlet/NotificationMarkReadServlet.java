package Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.UsersBean;
import Repository.NotificationRepository;

@WebServlet("/notifications/mark-read")
public class NotificationMarkReadServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final NotificationRepository notificationRepo = new NotificationRepository();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginuser = (session != null)
                ? (UsersBean) session.getAttribute("loginuser")
                : null;

        if (loginuser == null) {
            // not logged in
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        int userId = loginuser.getUserId();
        notificationRepo.markAllRead(userId);

        // no content is fine for AJAX
        response.setStatus(HttpServletResponse.SC_NO_CONTENT);
    }
}
