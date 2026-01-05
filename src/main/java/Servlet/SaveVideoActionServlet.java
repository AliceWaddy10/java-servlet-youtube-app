package Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.UsersBean;
import Repository.SaveVideoRepository;

@WebServlet("/user/save-video")
public class SaveVideoActionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        UsersBean loginUser =
                (UsersBean) request.getSession().getAttribute("loginuser");

        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String videoIdStr = request.getParameter("videoId");
        String returnUrl  = request.getParameter("returnUrl");

        // basic validation
        if (videoIdStr == null || videoIdStr.isBlank()) {
            // fallback: go home / user dashboard
            response.sendRedirect(request.getContextPath() + "/user");
            return;
        }

        int videoId;
        try {
            videoId = Integer.parseInt(videoIdStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/user");
            return;
        }

        SaveVideoRepository repo = new SaveVideoRepository();

        // TOGGLE save / unsave
        if (repo.isSaved(loginUser.getUserId(), videoId)) {
            repo.delete(loginUser.getUserId(), videoId);  // remove
        } else {
            repo.add(loginUser.getUserId(), videoId);     // add
        }

        // redirect back to where the user came from
        if (returnUrl == null || returnUrl.isBlank()) {
            // try HTTP Referer first, otherwise fallback to watch page
            String referer = request.getHeader("Referer");
            if (referer != null && !referer.isBlank()) {
                returnUrl = referer;
            } else {
                returnUrl = request.getContextPath() + "/watch?id=" + videoId;
            }
        }

        response.sendRedirect(returnUrl);
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        // allow GET to behave the same (optional)
        doPost(request, response);
    }
}
