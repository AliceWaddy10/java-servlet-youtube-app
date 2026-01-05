package Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.UsersBean;
import Model.ChannelBean;
import Model.VideoBean;
import Model.SubscriptionBean;               // <--- ADD THIS
import Repository.ChannelRepository;
import Repository.VideoRepository;
import Repository.SubscriptionRepository;

@WebServlet("/channel")
public class ChannelServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginUser = (session == null)
                ? null
                : (UsersBean) session.getAttribute("loginuser");

        ChannelRepository chRepo = new ChannelRepository();
        SubscriptionRepository subRepo = new SubscriptionRepository(); // <--- CREATE ONCE

        // ===== make data for header.jsp (switch channel, current channel) =====
        if (loginUser != null && loginUser.getRoleId() == 2) {

            // all channels of this user (for the modal list)
            List<ChannelBean> myChannels =
                    chRepo.getChannelsByUser(loginUser.getUserId());
            request.setAttribute("myChannels", myChannels);

            // selected channel is stored in session
            ChannelBean currentChannel =
                    (ChannelBean) session.getAttribute("currentChannel");

            // if nothing selected yet, pick first channel (if any)
            if (currentChannel == null &&
                myChannels != null && !myChannels.isEmpty()) {
                currentChannel = myChannels.get(0);
                session.setAttribute("currentChannel", currentChannel);
                session.setAttribute("currentChannelId", currentChannel.getId());
            }

            request.setAttribute("currentChannel", currentChannel);
        }
        // =====================================================================

        // ===== load subscriptions for sidebar.jsp =====
        if (loginUser != null) {
            List<SubscriptionBean> subs =
                    subRepo.getSubscriptionsByUser(loginUser.getUserId());
            request.setAttribute("subs", subs);
        }
        // =====================================================================

        // ---- normal channel page logic ----
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/video-list");
            return;
        }

        int channelId;
        try {
            channelId = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/video-list");
            return;
        }

        ChannelBean channel = chRepo.getChannelById(channelId);
        if (channel == null) {
            response.sendRedirect(request.getContextPath() + "/video-list");
            return;
        }

        VideoRepository vRepo = new VideoRepository();
        List<VideoBean> videos = vRepo.getVideosByChannel(channelId);

        int subCount = subRepo.countSubscribers(channelId);

        boolean isOwner = false;
        boolean subscribed = false;

        if (loginUser != null) {
            isOwner = (channel.getUserId() == loginUser.getUserId());
            if (!isOwner) {
                subscribed = subRepo.isSubscribed(loginUser.getUserId(), channelId);
            }
        }

        request.setAttribute("channel", channel);
        request.setAttribute("videos", videos);
        request.setAttribute("subCount", subCount);
        request.setAttribute("isOwner", isOwner);
        request.setAttribute("subscribed", subscribed);
        request.setAttribute("loginuser", loginUser);

        Object msgObj = (session == null) ? null : session.getAttribute("msg");
        if (msgObj != null) {
            request.setAttribute("msg", msgObj.toString());
            session.removeAttribute("msg");
        }

        String view = isOwner ? "/channel-detail.jsp" : "/channel-view.jsp";
        request.getRequestDispatcher(view).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
