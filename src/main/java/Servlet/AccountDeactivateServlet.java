package Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.UsersBean;
import Repository.UserRepository;

@WebServlet("/account-deactivate")
public class AccountDeactivateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final UserRepository userRepo = new UserRepository();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String ctx = request.getContextPath();

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(ctx + "/login");
            return;
        }

        UsersBean loginuser = (UsersBean) session.getAttribute("loginuser");
        if (loginuser == null) {
            response.sendRedirect(ctx + "/login");
            return;
        }

        String userIdStr      = request.getParameter("userId");
        String deactivateStr  = request.getParameter("deactivate");

        if (userIdStr == null || deactivateStr == null) {
            session.setAttribute("msg", "Invalid request.");
            response.sendRedirect(ctx + "/account-settings.jsp");
            return;
        }

        int userId;
        try {
            userId = Integer.parseInt(userIdStr);
        } catch (NumberFormatException e) {
            session.setAttribute("msg", "Invalid user.");
            response.sendRedirect(ctx + "/account-settings.jsp");
            return;
        }

        // only allow a user to change their own account
        if (userId != loginuser.getUserId()) {
            session.setAttribute("msg", "Permission denied.");
            response.sendRedirect(ctx + "/account-settings.jsp");
            return;
        }

        boolean deactivate =
                "1".equals(deactivateStr) || "true".equalsIgnoreCase(deactivateStr);

        int row = userRepo.updateDeactivate(userId, deactivate);

        if (row <= 0) {
            session.setAttribute("msg", "Update failed.");
            response.sendRedirect(ctx + "/account-settings.jsp");
            return;
        }

        // update object in memory
        loginuser.setDeactivate(deactivate);

        if (deactivate) {
            // DEACTIVATE → log out and go to login page
            session.removeAttribute("loginuser");
            session.removeAttribute("currentChannel");
            session.removeAttribute("currentChannelId");

            // keep message in session so LoginServlet can move it to request
            session.setAttribute("msg",
                    "Your account has been deactivated. You are now logged out.");

            response.sendRedirect(ctx + "/login");
        } else {
            // REACTIVATE → stay logged in, back to account settings
            session.setAttribute("loginuser", loginuser);
            session.setAttribute("msg", "Your account has been reactivated.");
            response.sendRedirect(ctx + "/account-settings.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        // optional: just redirect to settings
        response.sendRedirect(request.getContextPath() + "/account-settings.jsp");
    }
}
