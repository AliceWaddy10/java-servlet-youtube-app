package Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.ChannelBean;
import Model.UsersBean;
import Repository.ChannelRepository;
import Repository.SubscriptionRepository;

@WebServlet("/channels")
public class ChannelListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ChannelListServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        UsersBean loginUser = (UsersBean) request.getSession().getAttribute("loginuser");
        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        ChannelRepository channelRepo = new ChannelRepository();
        SubscriptionRepository subRepo = new SubscriptionRepository();

        // Channels used for main "Browse channels" list
        List<ChannelBean> channels = channelRepo.getAllChannels();
        request.setAttribute("channels", channels);
        request.setAttribute("loginUserId", loginUser.getUserId());

        // ====== IMPORTANT: channels owned by this user for Switch account modal ======
        List<ChannelBean> myChannels = channelRepo.getChannelsByUser(loginUser.getUserId());
        request.setAttribute("myChannels", myChannels);
        // ============================================================================

        request.getRequestDispatcher("channel-list.jsp").forward(request, response);
    }
}
