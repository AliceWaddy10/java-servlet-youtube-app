package Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.SubscriptionBean;
import Model.UsersBean;
import Repository.SubscriptionRepository;
import Model.NotificationChannelBean;
import Repository.NotificationChannelRepository;

@WebServlet("/user/subscriptions")
public class UserSubscriptionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public UserSubscriptionServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request,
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

        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        SubscriptionRepository subRepo = new SubscriptionRepository();
        NotificationChannelRepository notiRepo = new NotificationChannelRepository();
        switch (action) {
        case "add": {
            String chStr = request.getParameter("channelId");
            try {
                int channelId = Integer.parseInt(chStr);
                int row = subRepo.addSubscription(loginUser.getUserId(), channelId);
                if (row > 0) {
                    // create notification for owner channel
                    NotificationChannelBean n = new NotificationChannelBean();
                    n.setChannelId(channelId);                // owner channel
                    n.setActorUserId(loginUser.getUserId());  // who subscribed
                    n.setType("SUBSCRIBE");
                    notiRepo.addNotification(n);

                    session.setAttribute("msg", "Subscribed successfully.");
                } else {
                    session.setAttribute("msg", "Already subscribed or failed.");
                }
            } catch (NumberFormatException e) {
                session.setAttribute("msg", "Invalid channel ID.");
            }

                // redirect back – if 'returnUrl' provided, go there, else to list
                String returnUrl = request.getParameter("returnUrl");
                if (returnUrl != null && !returnUrl.isEmpty()) {
                    response.sendRedirect(returnUrl);
                } else {
                    response.sendRedirect(request.getContextPath() + "/user/subscriptions");
                }
                break;
            }

            case "delete": {
                // unsubscribe
                String chStr = request.getParameter("channelId");
                try {
                    int channelId = Integer.parseInt(chStr);
                    int row = subRepo.deleteSubscription(loginUser.getUserId(), channelId);
                    if (row > 0) {
                        session.setAttribute("msg", "Unsubscribed successfully.");
                    } else {
                        session.setAttribute("msg", "Failed to unsubscribe.");
                    }
                } catch (NumberFormatException e) {
                    session.setAttribute("msg", "Invalid channel ID.");
                }

                String returnUrl = request.getParameter("returnUrl");
                if (returnUrl != null && !returnUrl.isEmpty()) {
                    response.sendRedirect(returnUrl);
                } else {
                    response.sendRedirect(request.getContextPath() + "/user/subscriptions");
                }
                break;
            }

            case "list":
            default: {
                List<SubscriptionBean> subs =
                        subRepo.getSubscriptionsByUser(loginUser.getUserId());
                request.setAttribute("subs", subs);

                Object msgObj = session.getAttribute("msg");
                if (msgObj != null) {
                    request.setAttribute("msg", msgObj.toString());
                    session.removeAttribute("msg");
                }

                request.getRequestDispatcher("/user-subscription-list.jsp")
                       .forward(request, response);
                break;
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        // we’ll just use GET with query params for simplicity
        doGet(request, response);
    }
}
