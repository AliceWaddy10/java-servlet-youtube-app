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
import org.apache.catalina.connector.ClientAbortException;

@WebServlet("/video-file")
public class VideoFileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // 1MB buffer
    private static final int BUFFER_SIZE = 1024 * 1024;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing id");
            return;
        }

        int id;
        try {
            id = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid id");
            return;
        }

        VideoRepository repo = new VideoRepository();
        VideoBean video = repo.getVideoById(id);

        if (video == null || video.getVideoFile() == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        byte[] data = video.getVideoFile();
        long fileSize = data.length;

        // Content type & Accept-Ranges
        response.setContentType("video/mp4");
        response.setHeader("Accept-Ranges", "bytes");

        // Check Range header
        String rangeHeader = request.getHeader("Range");

        // =========================
        // NO RANGE -> SEND FULL FILE
        // =========================
        if (rangeHeader == null || rangeHeader.isEmpty()) {
            response.setStatus(HttpServletResponse.SC_OK); // 200
            response.setContentLengthLong(fileSize);

            try (ServletOutputStream out = response.getOutputStream()) {
                long bytesToWrite = fileSize;
                long currentPos = 0;

                while (bytesToWrite > 0) {
                    int chunkSize = (int) Math.min(BUFFER_SIZE, bytesToWrite);
                    out.write(data, (int) currentPos, chunkSize);
                    currentPos += chunkSize;
                    bytesToWrite -= chunkSize;
                }

                out.flush();
            } catch (ClientAbortException cae) {
                // client closed the connection – normal for streaming
                System.out.println("VideoFileServlet: client aborted connection for video id " + id);
            } catch (IOException ioe) {
                System.out.println("VideoFileServlet I/O error for video id " + id + ": " + ioe.getMessage());
            }
            return;
        }

        // =========================
        // RANGE REQUEST -> PARTIAL CONTENT (206)
        // =========================
        try {
            // Expect header like "bytes=start-end"
            // e.g. "bytes=0-" or "bytes=1000-2000"
            String rangeValue = rangeHeader.trim().toLowerCase();
            if (!rangeValue.startsWith("bytes=")) {
                // not supported format
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid Range header");
                return;
            }

            String[] ranges = rangeValue.replace("bytes=", "").split("-");
            long rangeStart = 0;
            long rangeEnd = fileSize - 1; // default to the end

            // parse start
            if (!ranges[0].isEmpty()) {
                rangeStart = Long.parseLong(ranges[0]);
            }

            // parse end
            if (ranges.length > 1 && !ranges[1].isEmpty()) {
                rangeEnd = Long.parseLong(ranges[1]);
            }

            // Validate range
            if (rangeStart > rangeEnd || rangeStart < 0 || rangeEnd >= fileSize) {
                response.setStatus(HttpServletResponse.SC_REQUESTED_RANGE_NOT_SATISFIABLE); // 416
                response.setHeader("Content-Range", "bytes */" + fileSize);
                return;
            }

            long contentLength = rangeEnd - rangeStart + 1;

            // Set 206 Partial Content
            response.setStatus(HttpServletResponse.SC_PARTIAL_CONTENT); // 206
            response.setHeader("Content-Range",
                    String.format("bytes %d-%d/%d", rangeStart, rangeEnd, fileSize));
            response.setHeader("Content-Length", String.valueOf(contentLength));

            try (ServletOutputStream out = response.getOutputStream()) {
                long bytesToWrite = contentLength;
                long currentPos = rangeStart;

                while (bytesToWrite > 0) {
                    int chunkSize = (int) Math.min(BUFFER_SIZE, bytesToWrite);
                    out.write(data, (int) currentPos, chunkSize);
                    currentPos += chunkSize;
                    bytesToWrite -= chunkSize;
                }

                out.flush();
            } catch (ClientAbortException cae) {
                System.out.println("VideoFileServlet (range) client aborted for video id " + id);
            } catch (IOException ioe) {
                System.out.println("VideoFileServlet (range) I/O error for video id " + id + ": " + ioe.getMessage());
            }

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid Range header");
        }
    }
}
