package Servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.UsersBean;
import Model.ChannelBean;
import Repository.UserRepository;
import Repository.ChannelRepository;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public LoginServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // if there is a session message (e.g. from deactivation), move it to request
        HttpSession session = request.getSession(false);
        if (session != null) {
            Object msg = session.getAttribute("msg");
            if (msg != null) {
                request.setAttribute("msg", msg.toString());
                session.removeAttribute("msg");
            }
        }

        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null ||
            email.trim().isEmpty() || password.trim().isEmpty()) {

            request.setAttribute("msg", "Email and password are required.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        email = email.trim();

        UserRepository userRepo = new UserRepository();

        // Get user even if banned or deactivated
        UsersBean user = userRepo.findByEmailAndPassword(email, password);

        // No user found
        if (user == null) {
            request.setAttribute("msg", "Invalid email or password.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // User exists but is banned
        if (user.isBan()) {
            request.setAttribute("msg", "Your account is banned. Please contact admin.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // Was this account deactivated?
        boolean wasDeactivated = user.isDeactivate();
        if (wasDeactivated) {
            int updated = userRepo.updateDeactivate(user.getUserId(), false);
            if (updated > 0) {
                user.setDeactivate(false);
            }
        }

        // Login OK: save in session
        HttpSession session = request.getSession();
        session.setAttribute("loginuser", user);

        // If user was deactivated before, set welcomeBackName for dashboard modal
        if (wasDeactivated) {
            session.setAttribute("welcomeBackName", user.getUsername());
        }

        // Auto-select channel for creators (roleId == 2)
        if (user.getRoleId() == 2) {
            ChannelRepository chRepo = new ChannelRepository();
            List<ChannelBean> allChannels = chRepo.getChannelsByUser(user.getUserId());
            List<ChannelBean> activeChannels = new ArrayList<>();

            if (allChannels != null) {
                for (ChannelBean ch : allChannels) {
                    if (!ch.isDeactivate()) {
                        activeChannels.add(ch);
                    }
                }
            }

            if (!activeChannels.isEmpty()) {
                ChannelBean defaultChannel = activeChannels.get(0);
                session.setAttribute("currentChannel", defaultChannel);
                session.setAttribute("currentChannelId", defaultChannel.getId());
            } else {
                session.removeAttribute("currentChannel");
                session.removeAttribute("currentChannelId");
            }
        } else {
            session.removeAttribute("currentChannel");
            session.removeAttribute("currentChannelId");
        }

        // Redirect based on role
        if (user.getRoleId() == 1) {
            response.sendRedirect(request.getContextPath() + "/admin");
        } else {
            response.sendRedirect(request.getContextPath() + "/user");
        }
    }
}
