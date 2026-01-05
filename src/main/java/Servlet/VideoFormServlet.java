package Servlet;   // adjust to your real package name if different

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import Model.VideoBean;
import Model.CategoryBean;
import Repository.VideoRepository;
import Repository.CategoryRepository;
import Repository.NotificationRepository;

@WebServlet("/video-form")           // must match action in video-form.jsp
@MultipartConfig(
        maxFileSize = 1024 * 1024 * 200,      // 200MB
        maxRequestSize = 1024 * 1024 * 250   // 250MB
)
public class VideoFormServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final VideoRepository videoRepo = new VideoRepository();
    private final CategoryRepository categoryRepo = new CategoryRepository();
    private final NotificationRepository notificationRepo = new NotificationRepository();

    // =============== SHOW FORM (GET) ===============
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        VideoBean video = null;

        if (idStr != null && !idStr.isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                video = videoRepo.getVideoById(id);
                request.setAttribute("video", video);
            } catch (NumberFormatException ignored) {}
        }

        // create mode → channelId comes as param
        if (video == null) {
            String chStr = request.getParameter("channelId");
            if (chStr != null && !chStr.isEmpty()) {
                try {
                    request.setAttribute("channelId", Integer.parseInt(chStr));
                } catch (NumberFormatException ignored) {}
            }
        }

        List<CategoryBean> categories = categoryRepo.getAllCategories();
        request.setAttribute("categories", categories);

        RequestDispatcher rd = request.getRequestDispatcher("/video-form.jsp");
        rd.forward(request, response);
    }

    // =============== HANDLE SUBMIT (POST) ===============
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // detect edit vs create
        String idStr = request.getParameter("id");
        boolean isEdit = (idStr != null && !idStr.isEmpty());
        Integer id = null;
        if (isEdit) {
            try {
                id = Integer.parseInt(idStr);
            } catch (NumberFormatException e) {
                isEdit = false;   // invalid id → treat as create
            }
        }

        int channelId = Integer.parseInt(request.getParameter("channelId"));
        String title = request.getParameter("title");
        String description = request.getParameter("description");

        String categoryIdStr = request.getParameter("categoryId");
        int categoryId = (categoryIdStr != null && !categoryIdStr.equals("0"))
                ? Integer.parseInt(categoryIdStr)
                : 0;

        boolean status = request.getParameter("status") != null;

        // durationSeconds from hidden field
        Integer durationSeconds = null;
        String durationStr = request.getParameter("durationSeconds");
        if (durationStr != null && !durationStr.trim().isEmpty()) {
            try {
                durationSeconds = Integer.parseInt(durationStr.trim());
            } catch (NumberFormatException ignored) {}
        }

        // file parts
        Part videoPart = request.getPart("videoFile");
        Part thumbPart = request.getPart("thumbnail");

        byte[] videoBytes = null;
        byte[] thumbBytes = null;

        // existing video (for edit mode)
        VideoBean existingVideo = null;
        if (isEdit && id != null) {
            existingVideo = videoRepo.getVideoById(id);
        }

        // video file
        if (videoPart != null && videoPart.getSize() > 0) {
            videoBytes = readBytes(videoPart);
        } else if (isEdit && existingVideo != null) {
            videoBytes = existingVideo.getVideoFile();
        }

        // thumbnail
        if (thumbPart != null && thumbPart.getSize() > 0) {
            thumbBytes = readBytes(thumbPart);
        } else {
            // null -> UPDATE query should keep existing thumbnail using COALESCE
            thumbBytes = null;
        }

        // validation
        if (title == null || title.trim().isEmpty() || videoBytes == null) {
            String msg = "Title and video file are required.";
            request.setAttribute("msg", msg);

            VideoBean v = new VideoBean();
            if (isEdit && id != null) v.setId(id);
            v.setChannelId(channelId);
            v.setTitle(title);
            v.setDescription(description);
            v.setCategoryId(categoryId);
            v.setStatus(status);
            v.setDurationSeconds(durationSeconds);

            request.setAttribute("video", v);
            request.setAttribute("channelId", channelId);

            List<CategoryBean> categories = categoryRepo.getAllCategories();
            request.setAttribute("categories", categories);

            RequestDispatcher rd = request.getRequestDispatcher("/video-form.jsp");
            rd.forward(request, response);
            return;
        }

        // build bean
        VideoBean v = new VideoBean();
        if (isEdit && id != null) v.setId(id);
        v.setChannelId(channelId);
        v.setTitle(title);
        v.setDescription(description);
        v.setCategoryId(categoryId);
        v.setStatus(status);
        v.setVideoFile(videoBytes);
        v.setThumbnail(thumbBytes);
        v.setDurationSeconds(durationSeconds);

        // ---------- SAVE + NOTIFICATIONS ----------
        if (isEdit && id != null) {
            videoRepo.updateVideo(v);

            // send notification for updated video
            notificationRepo.addNotificationsForNewVideo(channelId, id);

        } else {
            int newVideoId = videoRepo.createVideo(v);

            if (newVideoId > 0) {
                notificationRepo.addNotificationsForNewVideo(channelId, newVideoId);
            }
        }

        // back to channel video list
        response.sendRedirect(
                request.getContextPath() + "/video-list?channelId=" + channelId);
    }

    private byte[] readBytes(Part part) throws IOException {
        try (InputStream in = part.getInputStream();
             ByteArrayOutputStream baos = new ByteArrayOutputStream()) {

            byte[] buffer = new byte[8192];
            int len;
            while ((len = in.read(buffer)) != -1) {
                baos.write(buffer, 0, len);
            }
            return baos.toByteArray();
        }
    }
}
