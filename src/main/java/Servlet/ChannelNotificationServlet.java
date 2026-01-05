package Servlet;

import Model.ChannelBean;
import Model.NotificationChannelBean;
import Model.UsersBean;
import Repository.NotificationChannelRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/channel/notifications")
public class ChannelNotificationServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final NotificationChannelRepository notiRepo = new NotificationChannelRepository();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginUser = (session == null)
                ? null
                : (UsersBean) session.getAttribute("loginuser");

        ChannelBean currentChannel = (session == null)
                ? null
                : (ChannelBean) session.getAttribute("currentChannel");

        if (loginUser == null || currentChannel == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int channelId = currentChannel.getId();

        List<NotificationChannelBean> notifications =
                notiRepo.findByChannel(channelId);

        // mark all as read
        notiRepo.markAllAsRead(channelId);

        request.setAttribute("channel", currentChannel);
        request.setAttribute("notifications", notifications);

        request.getRequestDispatcher("/channel-notifications.jsp")
               .forward(request, response);
    }
}
