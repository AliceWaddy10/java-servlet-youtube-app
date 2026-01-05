package Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.ChannelBean;
import Model.UsersBean;
import Repository.ChannelRepository;

@WebServlet("/admin/channels")
public class AdminChannelServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AdminChannelServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginUser = (session == null) ? null : (UsersBean) session.getAttribute("loginuser");

        // must be logged in
        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // must be admin
        if (loginUser.getRoleId() != 1) {
            response.sendRedirect(request.getContextPath() + "/user");
            return;
        }

        ChannelRepository chanRepo = new ChannelRepository();
        List<ChannelBean> channels = chanRepo.getAllChannels();
        request.setAttribute("channels", channels);

        // flash message (must be before forward and only once)
        if (session != null) {
            Object msgObj = session.getAttribute("msg");
            if (msgObj != null) {
                request.setAttribute("msg", msgObj.toString());
                session.removeAttribute("msg");
            }
        }

        request.getRequestDispatcher("/admin-channel-list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginUser = (session == null) ? null : (UsersBean) session.getAttribute("loginuser");

        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        if (loginUser.getRoleId() != 1) {
            response.sendRedirect(request.getContextPath() + "/user");
            return;
        }

        String action = request.getParameter("action");
        if ("toggleBan".equals(action)) {
            String idStr = request.getParameter("channelId");
            String banStr = request.getParameter("ban");

            try {
                int channelId = Integer.parseInt(idStr);
                boolean ban = Boolean.parseBoolean(banStr);

                ChannelRepository repo = new ChannelRepository();
                int updated = repo.updateBan(channelId, ban);

                if (updated > 0) {
                    String msg = ban
                            ? "Channel " + channelId + " has been banned."
                            : "Channel " + channelId + " has been unbanned.";
                    session.setAttribute("msg", msg);
                } else {
                    session.setAttribute("msg", "Failed to update channel ban status.");
                }
            } catch (NumberFormatException e) {
                session.setAttribute("msg", "Invalid channel ID.");
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/channels");
    }
}
