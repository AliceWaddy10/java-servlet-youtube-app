package Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import javax.servlet.http.HttpSession;

import Model.UsersBean;
import Repository.UserRepository;

@WebServlet("/user/profile-update")
@MultipartConfig
public class UserProfileUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loginuser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        UsersBean loginUser = (UsersBean) session.getAttribute("loginuser");
        int userId = loginUser.getUserId();

        String firstName = request.getParameter("firstName");
        String lastName  = request.getParameter("lastName");
        String username  = request.getParameter("username");  // without @
        String email     = request.getParameter("email");
        String password  = request.getParameter("password");  // can be same as old

        Part profilePart = request.getPart("profile");
        byte[] profileBytes = null;

        // trim
        if (firstName != null) firstName = firstName.trim();
        if (lastName  != null) lastName  = lastName.trim();
        if (username  != null) username  = username.trim();
        if (email     != null) email     = email.trim();
        if (password  != null) password  = password.trim();

        // required fields
        if (firstName == null || lastName == null || username == null ||
            email == null || password == null ||
            firstName.isEmpty() || lastName.isEmpty() ||
            username.isEmpty() || email.isEmpty() || password.isEmpty()) {

            session.setAttribute("profileMsg", "All fields are required.");
            response.sendRedirect(request.getHeader("Referer"));
            return;
        }

        // remove leading @ if user typed it
        if (username.startsWith("@")) {
            username = username.substring(1);
        }

        // same USERNAME RULE as register
        if (!username.matches("^[A-Za-z0-9]{4,20}$")) {
            session.setAttribute("profileMsg",
                    "Username must be 4–20 characters, letters and numbers only (no spaces or symbols).");
            response.sendRedirect(request.getHeader("Referer"));
            return;
        }

        String fullUsername = "@" + username;

        if (!email.contains("@")) {
            session.setAttribute("profileMsg", "Invalid email format.");
            response.sendRedirect(request.getHeader("Referer"));
            return;
        }

        UserRepository userRepo = new UserRepository();

        // duplicate username check, excluding current user
        if (userRepo.isUsernameTakenByOther(fullUsername, userId)) {
            session.setAttribute("profileMsg", "Username already taken. Please choose another one.");
            response.sendRedirect(request.getHeader("Referer"));
            return;
        }

        // profile image: if no new image, keep old one from session bean
        if (profilePart != null && profilePart.getSize() > 0) {
            long maxSize = 2 * 1024 * 1024; // 2 MB
            if (profilePart.getSize() > maxSize) {
                session.setAttribute("profileMsg", "Profile image too large (max 2 MB).");
                response.sendRedirect(request.getHeader("Referer"));
                return;
            }
            profileBytes = profilePart.getInputStream().readAllBytes();
        } else {
            // keep current image
            profileBytes = loginUser.getProfile();
        }

        UsersBean updateBean = new UsersBean();
        updateBean.setUserId(userId);
        updateBean.setFirstName(firstName);
        updateBean.setLastName(lastName);
        updateBean.setUsername(fullUsername);
        updateBean.setEmail(email);
        updateBean.setPassword(password);
        updateBean.setProfile(profileBytes);

        int rows = userRepo.updateUserProfile(updateBean);

        if (rows > 0) {
            // refresh session user with latest info
            UsersBean fresh = userRepo.getUserById(userId);
            if (fresh != null) {
                session.setAttribute("loginuser", fresh);
            }
            session.setAttribute("profileMsg", "Profile updated successfully.");
        } else {
            session.setAttribute("profileMsg", "Failed to update profile. Please try again.");
        }

        // redirect back to same page – header.jsp will be included again
        response.sendRedirect(request.getHeader("Referer"));
    }
}
