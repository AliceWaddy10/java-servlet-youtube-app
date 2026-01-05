package Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.ChannelBean;
import Model.UsersBean;
import Repository.ChannelRepository;

@WebServlet("/channel-deactivate")
public class ChannelDeactivateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final ChannelRepository chRepo = new ChannelRepository();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        UsersBean loginuser = (UsersBean) session.getAttribute("loginuser");
        if (loginuser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // only creators
        if (loginuser.getRoleId() != 2) {
            response.sendRedirect(request.getContextPath() + "/user");
            return;
        }

        String chIdStr = request.getParameter("channelId");
        String deactivateStr = request.getParameter("deactivate");

        if (chIdStr == null || deactivateStr == null) {
            response.sendRedirect(request.getContextPath() + "/user/channel?msg=Invalid+request");
            return;
        }

        int channelId;
        try {
            channelId = Integer.parseInt(chIdStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/user/channel?msg=Invalid+channel");
            return;
        }

        ChannelBean ch = chRepo.getChannelById(channelId);
        if (ch == null || ch.getUserId() != loginuser.getUserId()) {
            response.sendRedirect(request.getContextPath() + "/user/channel?msg=Permission+denied");
            return;
        }

        boolean deactivate = "1".equals(deactivateStr) || "true".equalsIgnoreCase(deactivateStr);

        int row = chRepo.updateDeactivate(channelId, deactivate);

        if (row > 0) {
            // if this is the current channel in session, update it too
            ChannelBean currentChannel = (ChannelBean) session.getAttribute("currentChannel");
            if (currentChannel != null && currentChannel.getId() == channelId) {
                currentChannel.setDeactivate(deactivate);
                session.setAttribute("currentChannel", currentChannel);
            }

            if (deactivate) {
                // Deactivated: go back to channel list
                response.sendRedirect(request.getContextPath()
                        + "/user/channel?msg=Channel+deactivated");
            } else {
                // Reactivated: remember channel name and go to studio dashboard
                session.setAttribute("welcomeBackChannelName", ch.getName());
                response.sendRedirect(request.getContextPath() + "/channel-dashboard");
            }
        } else {
            response.sendRedirect(request.getContextPath()
                    + "/user/channel?msg=Update+failed");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/user");
    }
}
