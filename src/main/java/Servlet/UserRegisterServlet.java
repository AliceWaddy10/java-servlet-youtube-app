package Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import Model.UsersBean;
import Repository.UserRepository;

@WebServlet("/register")
@MultipartConfig
public class UserRegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public UserRegisterServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String firstName = request.getParameter("firstName");
        String lastName  = request.getParameter("lastName");
        String username  = request.getParameter("username");  // without @ in form
        String email     = request.getParameter("email");
        String password  = request.getParameter("password");

        // profile image
        Part profilePart = request.getPart("profile");
        byte[] profileBytes = null;
        if (profilePart != null && profilePart.getSize() > 0) {

            long maxSize = 2 * 1024 * 1024; // 2 MB
            if (profilePart.getSize() > maxSize) {
                request.setAttribute("msg", "Profile image too large (max 2 MB)");
                request.getRequestDispatcher("register.jsp").forward(request, response);
                return;
            }

            profileBytes = profilePart.getInputStream().readAllBytes();
        }

        // trim all
        if (firstName != null) firstName = firstName.trim();
        if (lastName  != null) lastName  = lastName.trim();
        if (username  != null) username  = username.trim();
        if (email     != null) email     = email.trim();
        if (password  != null) password  = password.trim();

        // validate required fields
        if (email == null || password == null || firstName == null || lastName == null || username == null ||
            email.isEmpty() || password.isEmpty() ||
            firstName.isEmpty() || lastName.isEmpty() || username.isEmpty()) {

            request.setAttribute("msg", "All fields are required!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // remove leading @ in case user typed it
        if (username.startsWith("@")) {
            username = username.substring(1);
        }

        // USERNAME RULE: only letters and numbers, length 4–20
        // no spaces, no special characters
        if (!username.matches("^[A-Za-z0-9]{4,20}$")) {
            request.setAttribute("msg",
                    "Username must be 4–20 characters, letters and numbers only (no spaces or symbols).");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // build @username to store
        String fullUsername = "@" + username;

        // simple email validation
        if (!email.contains("@")) {
            request.setAttribute("msg", "Invalid email format");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        UserRepository userRepo = new UserRepository();

        // duplicate username check
        if (userRepo.isUsernameTaken(fullUsername)) {
            request.setAttribute("msg", "Username already taken. Please choose another one.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        UsersBean user = new UsersBean();
        user.setFirstName(firstName);
        user.setLastName(lastName);
        user.setUsername(fullUsername);   // store with @
        user.setEmail(email);
        user.setPassword(password);
        user.setProfile(profileBytes);
        user.setBan(false);   // default: not banned
        user.setRoleId(2);    // default role: USER (id=2 from SQL)
        user.setDeactivate(false);

        int i = userRepo.registerUser(user);

        if (i > 0) {
            request.setAttribute("msg", "Register success. Please login.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            request.setAttribute("msg", "Register failed. Try again.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }

}
