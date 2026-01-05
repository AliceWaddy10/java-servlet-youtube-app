package Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.UsersBean;
import Model.NotificationBean;
import Repository.NotificationRepository;

@WebServlet("/notifications")
public class NotificationServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final NotificationRepository notificationRepo = new NotificationRepository();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // ✅ use the same session attribute as UserDashboardServlet
        UsersBean loginuser = (session != null)
                ? (UsersBean) session.getAttribute("loginuser")
                : null;

        if (loginuser == null) {
            // not logged in → go to login page
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int userId = loginuser.getUserId();

        // unread count for bell badge
        int unread = notificationRepo.countUnread(userId);
        request.setAttribute("unreadCount", unread);

        // OPTIONAL: mark all as read when opening page
        // notificationRepo.markAllRead(userId);

        // list notifications for this user
        List<NotificationBean> notifications =
                notificationRepo.getNotificationsByUser(userId);
        request.setAttribute("notifications", notifications);

        // also expose loginuser if header on this JSP needs it
        request.setAttribute("loginuser", loginuser);

        // forward to your notifications JSP (adjust path if different)
        RequestDispatcher rd =
                request.getRequestDispatcher("/notification.jsp");
        rd.forward(request, response);
    }
}
