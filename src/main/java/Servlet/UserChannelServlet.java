package Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import Model.ChannelBean;
import Model.UsersBean;
import Repository.ChannelRepository;

@WebServlet("/user/channel")
// match JSP text "Max 2MB"
@MultipartConfig(maxFileSize = 2 * 1024 * 1024) // 2 MB
public class UserChannelServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public UserChannelServlet() {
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

        // must be logged in
        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        ChannelRepository channelRepo = new ChannelRepository();

        switch (action) {

            // ---------- AJAX: CHECK NAME DUPLICATE ----------
            case "checkName": {
                String name = request.getParameter("name");
                String idStr = request.getParameter("id"); // for edit case

                boolean duplicate = false;

                if (name != null && !name.trim().isEmpty()) {
                    String trimmedName = name.trim();
                    try {
                        if (idStr == null || idStr.trim().isEmpty()) {
                            // create: any channel with this name?
                            duplicate = channelRepo.existsByName(trimmedName);
                        } else {
                            // update: any OTHER channel with this name?
                            int id = Integer.parseInt(idStr);
                            duplicate = channelRepo.existsByNameExceptId(trimmedName, id);
                        }
                    } catch (NumberFormatException e) {
                        // if id is bad, just fail safe (no duplicate)
                        duplicate = false;
                    }
                }

                response.setContentType("application/json;charset=UTF-8");
                response.getWriter().write("{\"duplicate\": " + duplicate + "}");
                return; // IMPORTANT: stop further processing
            }

            // ---------- CREATE FORM ----------
            case "new":
                // HARD LIMIT: user can have only 2 channels
                int count = channelRepo.countChannelsByUser(loginUser.getUserId());
                if (count >= 2) {
                    session.setAttribute("msg", "You can have only 2 channels.");
                    response.sendRedirect(request.getContextPath() + "/user/channel");
                    return;
                }

                request.setAttribute("channel", null);

                if (session.getAttribute("msg") != null) {
                    request.setAttribute("msg", session.getAttribute("msg"));
                    session.removeAttribute("msg");
                }

                request.getRequestDispatcher("/user-channel-form.jsp")
                       .forward(request, response);
                break;

            // ---------- EDIT FORM ----------
            case "edit": {
                String idStr = request.getParameter("id");
                try {
                    int id = Integer.parseInt(idStr);
                    ChannelBean ch = channelRepo.getChannelById(id);

                    // only owner can edit
                    if (ch == null || ch.getUserId() != loginUser.getUserId()) {
                        session.setAttribute("msg",
                                "Channel not found or you are not the owner.");
                        response.sendRedirect(request.getContextPath() + "/user/channel");
                        return;
                    }

                    request.setAttribute("channel", ch);

                    if (session.getAttribute("msg") != null) {
                        request.setAttribute("msg", session.getAttribute("msg"));
                        session.removeAttribute("msg");
                    }

                    request.getRequestDispatcher("/user-channel-form.jsp")
                           .forward(request, response);
                } catch (NumberFormatException e) {
                    session.setAttribute("msg", "Invalid channel ID.");
                    response.sendRedirect(request.getContextPath() + "/user/channel");
                }
                break;
            }

            // ---------- DELETE ----------
            case "delete": {
                String idStr = request.getParameter("id");
                try {
                    int id = Integer.parseInt(idStr);
                    int row = channelRepo.deleteChannel(id, loginUser.getUserId());

                    if (row > 0) {
                        session.setAttribute("msg", "Channel deleted successfully.");
                    } else {
                        session.setAttribute("msg", "Failed to delete channel.");
                    }
                } catch (NumberFormatException e) {
                    session.setAttribute("msg", "Invalid channel ID.");
                }

                response.sendRedirect(request.getContextPath() + "/user/channel");
                break;
            }

            // ---------- LIST ----------
            case "list":
            default:
                List<ChannelBean> channels =
                        channelRepo.getChannelsByUser(loginUser.getUserId());
                request.setAttribute("channels", channels);

                Object msgObj = session.getAttribute("msg");
                if (msgObj != null) {
                    request.setAttribute("msg", msgObj.toString());
                    session.removeAttribute("msg");
                }

                request.getRequestDispatcher("/user-channel-list.jsp")
                       .forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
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

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if (!"save".equals(action)) {
            doGet(request, response);
            return;
        }

        String idStr       = request.getParameter("id"); // null/empty => create
        String name        = request.getParameter("name");
        String description = request.getParameter("description");

        // basic validation
        if (name == null || name.trim().isEmpty()) {
            request.setAttribute("msg", "Channel name is required.");
            ChannelBean ch = new ChannelBean();
            if (idStr != null && !idStr.trim().isEmpty()) {
                try { ch.setId(Integer.parseInt(idStr)); } catch (NumberFormatException ignored) {}
            }
            ch.setName(name);
            ch.setDescription(description);
            request.setAttribute("channel", ch);

            request.getRequestDispatcher("/user-channel-form.jsp")
                   .forward(request, response);
            return;
        }

        String trimmedName = name.trim();
        ChannelRepository channelRepo = new ChannelRepository();

        // ---------- DUPLICATE NAME CHECK (SERVER SIDE) ----------
        try {
            boolean duplicate;
            int idForUpdate = 0;

            if (idStr == null || idStr.trim().isEmpty()) {
                // create: any channel with this name?
                duplicate = channelRepo.existsByName(trimmedName);
            } else {
                // update: any other channel with this name?
                idForUpdate = Integer.parseInt(idStr);
                duplicate = channelRepo.existsByNameExceptId(trimmedName, idForUpdate);
            }

            if (duplicate) {
                request.setAttribute("msg", "Channel name already exists.");

                ChannelBean ch = new ChannelBean();
                if (idStr != null && !idStr.trim().isEmpty()) {
                    try { ch.setId(Integer.parseInt(idStr)); } catch (NumberFormatException ignored) {}
                }
                ch.setName(trimmedName);
                ch.setDescription(description);
                request.setAttribute("channel", ch);

                request.getRequestDispatcher("/user-channel-form.jsp")
                       .forward(request, response);
                return;
            }
        } catch (NumberFormatException e) {
            // bad id during update
            session.setAttribute("msg", "Invalid channel ID.");
            response.sendRedirect(request.getContextPath() + "/user/channel");
            return;
        }

        // ---------- HANDLE PROFILE IMAGE AFTER WE KNOW NAME IS OK ----------
        Part profilePart = request.getPart("profile");
        byte[] profileBytes = null;
        if (profilePart != null && profilePart.getSize() > 0) {
            long maxSize = 2L * 1024 * 1024; // 2MB, match @MultipartConfig and JSP
            if (profilePart.getSize() > maxSize) {
                request.setAttribute("msg", "Profile image too large (max 2 MB).");

                ChannelBean ch = new ChannelBean();
                if (idStr != null && !idStr.trim().isEmpty()) {
                    try { ch.setId(Integer.parseInt(idStr)); } catch (NumberFormatException ignored) {}
                }
                ch.setName(trimmedName);
                ch.setDescription(description);
                request.setAttribute("channel", ch);

                request.getRequestDispatcher("/user-channel-form.jsp")
                       .forward(request, response);
                return;
            }
            profileBytes = profilePart.getInputStream().readAllBytes();
        }

        try {
            if (idStr == null || idStr.trim().isEmpty()) {
                // ---------- CREATE ----------

                // HARD LIMIT CHECK AGAIN (in POST)
                int count = channelRepo.countChannelsByUser(loginUser.getUserId());
                if (count >= 2) {
                    session.setAttribute("msg", "You can have only 2 channels.");
                    response.sendRedirect(request.getContextPath() + "/user/channel");
                    return;
                }

                ChannelBean ch = new ChannelBean();
                ch.setUserId(loginUser.getUserId());
                ch.setName(trimmedName);
                ch.setDescription(description != null ? description.trim() : null);
                ch.setProfile(profileBytes); // may be null
                ch.setBan(false);
                ch.setDeactivate(false);

                int row = channelRepo.createChannel(ch);
                if (row > 0) {
                    session.setAttribute("msg", "Channel created successfully.");
                } else {
                    session.setAttribute("msg", "Failed to create channel.");
                }
            } else {
                // ---------- UPDATE ----------
                int id = Integer.parseInt(idStr);

                ChannelBean exist = channelRepo.getChannelById(id);
                if (exist == null || exist.getUserId() != loginUser.getUserId()) {
                    session.setAttribute("msg", "Channel not found or you are not the owner.");
                    response.sendRedirect(request.getContextPath() + "/user/channel");
                    return;
                }

                ChannelBean ch = new ChannelBean();
                ch.setId(id);
                ch.setUserId(loginUser.getUserId());
                ch.setName(trimmedName);
                ch.setDescription(description != null ? description.trim() : null);
                ch.setProfile(profileBytes); // null => keep old photo via COALESCE in repo
                ch.setBan(exist.isBan());
                ch.setDeactivate(exist.isDeactivate());

                int row = channelRepo.updateChannel(ch);
                if (row > 0) {
                    session.setAttribute("msg", "Channel updated successfully.");
                } else {
                    session.setAttribute("msg", "Failed to update channel.");
                }
            }
        } catch (NumberFormatException e) {
            session.setAttribute("msg", "Invalid channel ID.");
        }

        // PRG pattern
        response.sendRedirect(request.getContextPath() + "/user/channel");
    }
}
