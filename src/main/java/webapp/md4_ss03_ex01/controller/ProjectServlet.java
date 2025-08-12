package webapp.md4_ss03_ex01.controller;

import webapp.md4_ss03_ex01.entity.Project;
import webapp.md4_ss03_ex01.service.IProjectService;
import webapp.md4_ss03_ex01.service.IProjectServiceImp;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "projects", value = "/projects")
public class ProjectServlet extends HttpServlet {
    IProjectService projectService = new IProjectServiceImp();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null || action.trim().isEmpty()) {
            action = "list";
        }
        switch (action) {
            case "list":
                List<Project> projects = projectService.getProjects();
                req.setAttribute("projects", projects);
                req.getRequestDispatcher("/view/list.jsp").forward(req, resp);
                break;
            case "add":
                break;
            case "edit":
                break;
            case "delete":
                break;
            default:
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

    }
}
