package Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.UsersBean;
import Model.VideoBean;
import Repository.VideoRepository;

@WebServlet("/admin/videos")
public class AdminVideoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final VideoRepository videoRepo = new VideoRepository();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        UsersBean loginUser = (UsersBean) request.getSession().getAttribute("loginuser");
        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // only admin
        if (loginUser.getRoleId() != 1) {
            response.getWriter().println("403 - You are not allowed to access admin page.");
            return;
        }

        // load all non-deleted, active videos
        List<VideoBean> videos = videoRepo.getAllVideos();
        request.setAttribute("videos", videos);

        Object msg = request.getSession().getAttribute("msg");
        if (msg != null) {
            request.setAttribute("msg", msg.toString());
            request.getSession().removeAttribute("msg");
        }

        // forward to JSP
        request.getRequestDispatcher("/admin-video-list.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
