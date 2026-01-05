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

@WebServlet("/switch-channel")   // matches action="${pageContext.request.contextPath}/switch-channel"
public class SwitchChannelServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final ChannelRepository channelRepo = new ChannelRepository();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        handleSwitch(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        handleSwitch(request, response);
    }

    private void handleSwitch(HttpServletRequest request,
                              HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        UsersBean loginUser = (UsersBean) session.getAttribute("loginuser");
        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // only creators (roleId == 2) can have channels
        if (loginUser.getRoleId() != 2) {
            response.sendRedirect(request.getContextPath() + "/user");
            return;
        }

        // channel id can come as "channelId" or "id"
        String idStr = request.getParameter("channelId");
        if (idStr == null || idStr.isEmpty()) {
            idStr = request.getParameter("id");
        }

        if (idStr == null || idStr.trim().isEmpty()) {
            String fallback = request.getContextPath() + "/user/channel";
            response.sendRedirect(fallback);
            return;
        }

        int channelId;
        try {
            channelId = Integer.parseInt(idStr.trim());
        } catch (NumberFormatException e) {
            String fallback = request.getContextPath() + "/user/channel";
            response.sendRedirect(fallback);
            return;
        }

        ChannelBean channel = channelRepo.getChannelById(channelId);

        // channel must exist and belong to this user
        if (channel == null || channel.getUserId() != loginUser.getUserId()) {
            String fallback = request.getContextPath() + "/user/channel";
            response.sendRedirect(fallback);
            return;
        }

        // ==== NEW: if channel is banned, DO NOT switch to it ====
        // Adjust isBan() to getBan() if your bean uses that name.
        if (channel.isBan()) {
            // Optional: store a message if you want to show it somewhere
            session.setAttribute("bannedChannelName", channel.getName());
            // go back to channel list (or dashboard if you prefer)
            response.sendRedirect(request.getContextPath() + "/user/channel");
            return;
        }

        // store selected channel in session
        session.setAttribute("currentChannel", channel);
        session.setAttribute("currentChannelId", channel.getId());

        // ========= REDIRECT AFTER SWITCH =========
        // If caller passed ?returnUrl=..., use it. Otherwise go to the channel dashboard.
        String returnUrl = request.getParameter("returnUrl");
        if (returnUrl == null || returnUrl.trim().isEmpty()) {
            // default: creator's channel dashboard
            returnUrl = request.getContextPath() + "/channel-dashboard";
        }

        response.sendRedirect(returnUrl);
    }
}
