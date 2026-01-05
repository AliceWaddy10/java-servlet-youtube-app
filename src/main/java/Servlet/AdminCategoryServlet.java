package Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.UsersBean;
import Model.CategoryBean;
import Repository.CategoryRepository;

@WebServlet("/admin/categories")
public class AdminCategoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        UsersBean loginUser = (UsersBean) request.getSession().getAttribute("loginuser");
        if (loginUser == null || loginUser.getRoleId() != 1) {
            response.getWriter().println("403 - You are not allowed to access admin page.");
            return;
        }

        CategoryRepository categoryRepo = new CategoryRepository();
        List<CategoryBean> categories = categoryRepo.getAllCategories();
        request.setAttribute("categories", categories);

        Object msg = request.getSession().getAttribute("msg");
        if (msg != null) {
            request.setAttribute("msg", msg.toString());
            request.getSession().removeAttribute("msg");
        }

        // NOTE: leading slash = from webapp root
        request.getRequestDispatcher("/admin-categories.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        UsersBean loginUser = (UsersBean) request.getSession().getAttribute("loginuser");
        if (loginUser == null || loginUser.getRoleId() != 1) {
            response.getWriter().println("403 - You are not allowed to access admin page.");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/admin/categories");
            return;
        }

        CategoryRepository categoryRepo = new CategoryRepository();
        String msg = null;

        try {
            switch (action) {
                case "create": {
                    String name = request.getParameter("name");
                    if (name == null || name.trim().isEmpty()) {
                        msg = "Category name is required.";
                        break;
                    }
                    CategoryBean c = new CategoryBean();
                    c.setName(name.trim());
                    int row = categoryRepo.addCategory(c);
                    msg = row > 0 ? "Category created." : "Failed to create category.";
                    break;
                }
                case "update": {
                    String idStr = request.getParameter("id");
                    String name = request.getParameter("name");
                    int id = Integer.parseInt(idStr);

                    CategoryBean c = new CategoryBean();
                    c.setId(id);
                    c.setName(name != null ? name.trim() : "");
                    int row = categoryRepo.updateCategory(c);
                    msg = row > 0 ? "Category updated." : "Failed to update category.";
                    break;
                }
                case "delete": {
                    String idStr = request.getParameter("id");
                    int id = Integer.parseInt(idStr);
                    int row = categoryRepo.deleteCategory(id);
                    msg = row > 0 ? "Category deleted." : "Failed to delete category.";
                    break;
                }
                default:
                    msg = "Unknown action.";
            }
        } catch (NumberFormatException e) {
            msg = "Invalid category ID.";
        }

        request.getSession().setAttribute("msg", msg);
        response.sendRedirect(request.getContextPath() + "/admin/categories");
    }
}
