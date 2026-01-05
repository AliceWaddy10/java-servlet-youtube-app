package Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.UsersBean;

@WebServlet("/account-settings")
public class AccountSettingsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UsersBean loginuser = (session == null)
                ? null
                : (UsersBean) session.getAttribute("loginuser");

        // must be logged in
        if (loginuser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // make sure JSP can use loginuser
        request.setAttribute("loginuser", loginuser);

        // optional message (?msg=...)
        String msg = request.getParameter("msg");
        if (msg != null && !msg.isEmpty()) {
            request.setAttribute("msg", msg);
        }

        // NOTE: no leading "/" – same style as your LoginServlet
        request.getRequestDispatcher("account-settings.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
