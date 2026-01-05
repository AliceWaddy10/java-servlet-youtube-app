package Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.VideoBean;
import Model.UsersBean;
import Repository.VideoRepository;

@WebServlet("/video-list")
public class VideoListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public VideoListServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        UsersBean loginUser = (UsersBean) request.getSession().getAttribute("loginuser");
        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        VideoRepository repo = new VideoRepository();
        List<VideoBean> videos = repo.getAllVideos();

        request.setAttribute("videos", videos);
        request.getRequestDispatcher("video-list.jsp").forward(request, response);
    }
}
