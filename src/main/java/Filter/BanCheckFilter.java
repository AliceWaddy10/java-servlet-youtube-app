package Filter;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;

import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.UsersBean;
import Repository.UserRepository;

@WebFilter("/*")  // apply to all requests
public class BanCheckFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // no init
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
                         FilterChain chain) throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String path = req.getRequestURI();

        // Allow login/logout pages and static resources
        if (path.endsWith("/login") ||
            path.endsWith("/login.jsp") ||
            path.endsWith("/logout") ||
            path.contains("/css/") ||
            path.contains("/js/") ||
            path.contains("/images/")) {

            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        if (session != null) {
            UsersBean loginUser = (UsersBean) session.getAttribute("loginuser");

            if (loginUser != null) {
                UserRepository userRepo = new UserRepository();
                UsersBean freshUser = userRepo.getUserById(loginUser.getUserId());

                // ❗ If DB says is_ban = 1, kick them out
                if (freshUser != null && freshUser.isBan()) {
                    session.invalidate();  // auto logout

                    req.setAttribute("msg", "Your account is banned. Please contact admin.");

                    // Forward to login.jsp (your login page)
                    req.getRequestDispatcher("/login.jsp").forward(req, res);
                    return;
                }
            }
        }

        // user not banned → continue
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // no destroy
    }
}
