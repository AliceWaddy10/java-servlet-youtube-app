package Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.VideoBean;
import Repository.VideoRepository;

@WebServlet("/thumbnail")
public class ThumbnailServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final VideoRepository videoRepo = new VideoRepository();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Try videoId first (saved-videos.jsp), then id (user-dashboard.jsp)
        String idStr = request.getParameter("videoId");
        if (idStr == null || idStr.isEmpty()) {
            idStr = request.getParameter("id");
        }

        if (idStr == null || idStr.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing video id");
            return;
        }

        int id;
        try {
            id = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid video id");
            return;
        }

        // include soft-deleted videos so other pages can still show thumbs
        VideoBean v = videoRepo.getVideoByIdIncludingDeleted(id);
        if (v == null || v.getThumbnail() == null || v.getThumbnail().length == 0) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        byte[] thumb = v.getThumbnail();

        // change to image/png if you store PNG
        response.setContentType("image/jpeg");
        response.setContentLength(thumb.length);

        try (ServletOutputStream out = response.getOutputStream()) {
            out.write(thumb);
            out.flush();
        }
        catch (IOException ex) {
            String msg = ex.getMessage();
            if (msg != null &&
                msg.contains("An established connection was aborted")) {
                System.out.println("ThumbnailServlet: client aborted connection for id=" + id);
                return;
            }

            if (!response.isCommitted()) {
                response.reset();
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            } else {
                System.out.println("ThumbnailServlet: IO error after commit for id=" + id);
                ex.printStackTrace();
            }
        }
    }
}
