package Servlet;

import Repository.VideoRepository;
import Model.VideoBean;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/video-delete")
public class VideoDeleteServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final VideoRepository videoRepo = new VideoRepository();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/video-list");
            return;
        }

        int id;
        try {
            id = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/video-list");
            return;
        }

        // get video (only non-deleted will be found)
        VideoBean v = videoRepo.getVideoById(id);
        if (v != null) {
            videoRepo.deleteVideo(id);  // soft delete + purge old ones
        }

        // go back to previous page if possible
        String referer = request.getHeader("Referer");
        if (referer != null && !referer.isEmpty()) {
            response.sendRedirect(referer);
        } else {
            response.sendRedirect(request.getContextPath() + "/video-list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
