package Servlet;

import Model.ChannelBean;
import Model.UsersBean;
import Model.VideoBean;
import Repository.ChannelRepository;
import Repository.VideoRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/channel/recently-deleted")   // URL: /channel/recently-deleted?channelId=...
public class RecentlyDeletedVideoServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ChannelRepository channelRepo = new ChannelRepository();
    private final VideoRepository videoRepo   = new VideoRepository();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String chStr = request.getParameter("channelId");
        if (chStr == null || chStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/user/channel");
            return;
        }

        int channelId;
        try {
            channelId = Integer.parseInt(chStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/user/channel");
            return;
        }

        ChannelBean channel = channelRepo.getChannelById(channelId);
        if (channel == null) {
            response.sendRedirect(request.getContextPath() + "/user/channel");
            return;
        }

        // Optional: only the owner can see recently deleted
        HttpSession session = request.getSession(false);
        UsersBean loginuser = (session != null)
                ? (UsersBean) session.getAttribute("loginuser")
                : null;

        if (loginuser == null || loginuser.getUserId() != channel.getUserId()) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        // get soft-deleted videos (within last 30 days)
        List<VideoBean> deletedVideos =
                videoRepo.getRecentlyDeletedVideosByChannel(channelId);

        request.setAttribute("channel", channel);
        request.setAttribute("deletedVideos", deletedVideos);

        // your JSP file
        request.getRequestDispatcher("/recently-deleted-video.jsp")
               .forward(request, response);
    }
}
