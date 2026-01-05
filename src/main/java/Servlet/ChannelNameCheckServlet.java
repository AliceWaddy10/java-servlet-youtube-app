package Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Repository.ChannelRepository;

@WebServlet("/channel-name-check")
public class ChannelNameCheckServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        boolean exists = false;

        if (name != null && !name.trim().isEmpty()) {
            ChannelRepository repo = new ChannelRepository();
            exists = repo.existsByName(name.trim());
        }

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        String json = "{\"exists\":" + exists + "}";
        response.getWriter().write(json);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
