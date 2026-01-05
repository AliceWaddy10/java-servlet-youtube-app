package Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import Model.UsersBean;
import Repository.UserRepository;

@WebServlet("/admin/profile")
@MultipartConfig
public class AdminProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AdminProfileServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginUser = (session == null) ? null : (UsersBean) session.getAttribute("loginuser");

        if (loginUser == null || loginUser.getRoleId() != 1) {
            response.getWriter().println("403 - You are not allowed to access admin profile.");
            return;
        }

        // reload from DB to show latest info
        UserRepository userRepo = new UserRepository();
        UsersBean freshUser = userRepo.getUserById(loginUser.getUserId());
        if (freshUser == null) {
            response.getWriter().println("User not found.");
            return;
        }

        request.setAttribute("adminUser", freshUser);

        Object msg = session.getAttribute("msg");
        if (msg != null) {
            request.setAttribute("msg", msg.toString());
            session.removeAttribute("msg");
        }

        request.getRequestDispatcher("/admin-profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginUser = (session == null) ? null : (UsersBean) session.getAttribute("loginuser");

        if (loginUser == null || loginUser.getRoleId() != 1) {
            response.getWriter().println("403 - You are not allowed to update admin profile.");
            return;
        }

        UserRepository userRepo = new UserRepository();
        UsersBean dbUser = userRepo.getUserById(loginUser.getUserId());
        if (dbUser == null) {
            session.setAttribute("msg", "User not found.");
            response.sendRedirect(request.getContextPath() + "/admin/profile");
            return;
        }

        String firstName = request.getParameter("firstName");
        String lastName  = request.getParameter("lastName");
        String username  = request.getParameter("username");  // handle (without @)
        String email     = request.getParameter("email");
        String password  = request.getParameter("password");
        String confirm   = request.getParameter("confirmPassword");

        // trim all
        if (firstName != null) firstName = firstName.trim();
        if (lastName  != null) lastName  = lastName.trim();
        if (username  != null) username  = username.trim();
        if (email     != null) email     = email.trim();
        if (password  != null) password  = password.trim();
        if (confirm   != null) confirm   = confirm.trim();

        // validate required basic fields (except password can be empty = keep old)
        if (firstName == null || lastName == null || username == null || email == null ||
            firstName.isEmpty() || lastName.isEmpty() || username.isEmpty() || email.isEmpty()) {

            session.setAttribute("msg", "First name, last name, username and email are required.");
            response.sendRedirect(request.getContextPath() + "/admin/profile");
            return;
        }

        // build @username format
        String fullUsername = username.startsWith("@") ? username : "@" + username;

        // simple email validation
        if (!email.contains("@")) {
            session.setAttribute("msg", "Invalid email format.");
            response.sendRedirect(request.getContextPath() + "/admin/profile");
            return;
        }

        // password update logic: if new password provided, check confirmation
        String finalPassword = dbUser.getPassword(); // default: keep old
        if (password != null && !password.isEmpty()) {
            if (!password.equals(confirm)) {
                session.setAttribute("msg", "Password and confirmation do not match.");
                response.sendRedirect(request.getContextPath() + "/admin/profile");
                return;
            }
            if (password.length() < 8) {
                session.setAttribute("msg", "Password must be at least 8 characters.");
                response.sendRedirect(request.getContextPath() + "/admin/profile");
                return;
            }
            finalPassword = password;
        }

        // duplicate username check (exclude current admin)
        if (userRepo.isUsernameTakenByOther(fullUsername, dbUser.getUserId())) {
            session.setAttribute("msg", "Username already taken. Please choose another one.");
            response.sendRedirect(request.getContextPath() + "/admin/profile");
            return;
        }

        // profile image
        byte[] profileBytes = dbUser.getProfile(); // keep existing by default
        Part profilePart = request.getPart("profile");
        if (profilePart != null && profilePart.getSize() > 0) {
            long maxSize = 2 * 1024 * 1024; // 2 MB
            if (profilePart.getSize() > maxSize) {
                session.setAttribute("msg", "Profile image too large (max 2 MB)");
                response.sendRedirect(request.getContextPath() + "/admin/profile");
                return;
            }
            profileBytes = profilePart.getInputStream().readAllBytes();
        }

        // build new bean to update
        UsersBean updated = new UsersBean();
        updated.setUserId(dbUser.getUserId());
        updated.setRoleId(dbUser.getRoleId());        // keep role
        updated.setProfile(profileBytes);
        updated.setUsername(fullUsername);
        updated.setEmail(email);
        updated.setPassword(finalPassword);
        updated.setFirstName(firstName);
        updated.setLastName(lastName);
        updated.setBan(dbUser.isBan());               // keep flags
        updated.setDeactivate(dbUser.isDeactivate());
        updated.setCreateAt(dbUser.getCreateAt());    // keep created date
        updated.setRoleName(dbUser.getRoleName());    // for display

        int row = userRepo.updateUserProfile(updated);

        if (row > 0) {
            // update session loginuser so header shows fresh info
            session.setAttribute("loginuser", updated);
            session.setAttribute("msg", "Profile updated successfully.");
        } else {
            session.setAttribute("msg", "Failed to update profile. Please try again.");
        }

        response.sendRedirect(request.getContextPath() + "/admin");
    }
}
