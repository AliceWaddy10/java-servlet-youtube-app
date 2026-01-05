package Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.UsersBean;
import Model.VideoBean;
import Model.SubscriptionBean;
import Model.ChannelBean;
import Repository.SaveVideoRepository;
import Repository.SubscriptionRepository;
import Repository.ChannelRepository;

@WebServlet("/saved-videos")
public class SaveVideoListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final ChannelRepository channelRepo = new ChannelRepository();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // check login
        UsersBean loginUser =
                (UsersBean) request.getSession().getAttribute("loginuser");
        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int userId = loginUser.getUserId();

        // 1) saved videos
        SaveVideoRepository saveRepo = new SaveVideoRepository();
        List<VideoBean> videos = saveRepo.getSavedVideosByUser(userId);
        request.setAttribute("videos", videos);

        // 2) subscriptions for sidebar (sidebar expects "subs")
        SubscriptionRepository subRepo = new SubscriptionRepository();
        List<SubscriptionBean> subs = subRepo.getSubscriptionsByUser(userId);
        request.setAttribute("subs", subs);

        // 3) channels for header switch-channel modal
        if (loginUser.getRoleId() == 2) {
            List<ChannelBean> myChannels =
                    channelRepo.getChannelsByUserId(userId);
            request.setAttribute("myChannels", myChannels);
        }

        // 4) current user (used in header/sidebar/etc.)
        request.setAttribute("loginuser", loginUser);

        // 5) forward to JSP
        request.getRequestDispatcher("/saved-video.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        // no POST behavior for this page; just delegate to GET
        doGet(request, response);
    }
}
