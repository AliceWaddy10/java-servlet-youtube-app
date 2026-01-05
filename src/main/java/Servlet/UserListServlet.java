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
import Repository.UserRepository;

@WebServlet(name = "UserListServlet", urlPatterns = {"/admin/users"})
public class UserListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public UserListServlet() {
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

        // must be admin (role_id == 1)
        if (loginUser.getRoleId() != 1) {
            response.getWriter().println("403 - You are not allowed to access this page.");
            return;
        }

        UserRepository userRepo = new UserRepository();
        List<UsersBean> users = userRepo.getAllUsers();

        request.setAttribute("users", users);

        // IMPORTANT: use absolute path from context root
        // make sure user-list.jsp is in WebContent/user-list.jsp or src/main/webapp/user-list.jsp
        request.getRequestDispatcher("/admin-user-list.jsp").forward(request, response);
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
            response.getWriter().println("403 - You are not allowed to access this page.");
            return;
        }

        String action = request.getParameter("action");

        if ("toggleBan".equals(action)) {
            String userIdStr = request.getParameter("userId");
            String banStr = request.getParameter("ban");  // "true" or "false"

            try {
                int userId = Integer.parseInt(userIdStr);
                boolean ban = Boolean.parseBoolean(banStr);

                UserRepository userRepo = new UserRepository();
                int updated = userRepo.updateBan(userId, ban);

                if (updated > 0) {
                    String msg = ban
                            ? "User " + userId + " has been banned."
                            : "User " + userId + " has been unbanned.";
                    request.setAttribute("msg", msg);
                } else {
                    request.setAttribute("msg", "Failed to update ban status for user " + userId + ".");
                }
            } catch (NumberFormatException e) {
                request.setAttribute("msg", "Invalid user ID.");
            }
        }

        // reload list
        doGet(request, response);
    }
}
