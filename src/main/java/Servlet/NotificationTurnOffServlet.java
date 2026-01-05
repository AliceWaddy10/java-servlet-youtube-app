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
import Repository.SubscriptionRepository;

@WebServlet("/notifications/turn-off")
public class NotificationTurnOffServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final NotificationRepository notificationRepo = new NotificationRepository();
    private final SubscriptionRepository subscriptionRepo = new SubscriptionRepository();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginuser = (session != null)
                ? (UsersBean) session.getAttribute("loginuser")
                : null;

        if (loginuser == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        String chStr = request.getParameter("channelId");
        try {
            int channelId = Integer.parseInt(chStr);
            int userId = loginuser.getUserId();

            // unsubscribe
            subscriptionRepo.deleteSubscription(userId, channelId);
            // remove all notifications from that channel
            notificationRepo.deleteByChannel(userId, channelId);

            response.setStatus(HttpServletResponse.SC_NO_CONTENT);
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
        }
    }
}
