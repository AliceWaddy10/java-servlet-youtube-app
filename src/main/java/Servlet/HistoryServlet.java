package Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.HistoryBean;
import Model.SubscriptionBean;
import Model.UsersBean;
import Repository.HistoryRepository;
import Repository.SubscriptionRepository;

@WebServlet("/history")
public class HistoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        UsersBean loginUser =
                (UsersBean) request.getSession().getAttribute("loginuser");
        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int userId = loginUser.getUserId();

        // 1) history list
        HistoryRepository repo = new HistoryRepository();
        List<HistoryBean> history = repo.getHistoryByUser(userId);
        request.setAttribute("history", history);

        // 2) subscriptions list for sidebar.jsp
        SubscriptionRepository subRepo = new SubscriptionRepository();
        List<SubscriptionBean> subs = subRepo.getSubscriptionsByUser(userId);
        request.setAttribute("subs", subs);

        // 3) user for header/sidebar
        request.setAttribute("loginuser", loginUser);

        request.getRequestDispatcher("history.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        UsersBean loginUser =
                (UsersBean) request.getSession().getAttribute("loginuser");
        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        HistoryRepository repo = new HistoryRepository();

        if ("clear".equals(action)) {
            repo.clearHistory(loginUser.getUserId());
            response.sendRedirect(request.getContextPath() + "/history");
        } else {
            doGet(request, response);
        }
    }
}
