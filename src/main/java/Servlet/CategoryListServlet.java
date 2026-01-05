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

@WebServlet("/categories")
public class CategoryListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        UsersBean loginUser = (UsersBean) request.getSession().getAttribute("loginuser");
        request.setAttribute("loginuser", loginUser);

        CategoryRepository categoryRepo = new CategoryRepository();
        List<CategoryBean> categories = categoryRepo.getAllCategories();
        request.setAttribute("categories", categories);

        request.getRequestDispatcher("category-list.jsp").forward(request, response);
    }
}
