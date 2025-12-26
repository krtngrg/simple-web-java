package controller;

import model.Student;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 1, // 1MB
        maxFileSize = 1024 * 1024 * 5,       // 5MB
        maxRequestSize = 1024 * 1024 * 10    // 10MB
)
@WebServlet("/student")
public class StudentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher requestDispatcher = request.getRequestDispatcher("student.jsp");
        requestDispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Student> studentList = new ArrayList<>();
        Student s1 = new Student();
        s1.setUsername(request.getParameter("username"));
        s1.setEmail(request.getParameter("email"));
        s1.setPassword(request.getParameter("password"));
        s1.setPhone(request.getParameter("phone"));
        s1.setGender(request.getParameter("gender"));
        studentList.add(s1);


        Student s2 = new Student();
        s1.setUsername("Aising");
        s1.setEmail("aising@gmail.com");
        s1.setPassword("not null");
        s1.setPhone("98989898");
        s1.setGender("Male");
        studentList.add(s2);

        Part filePart = request.getPart("profileImage");
        String fileName = filePart.getSubmittedFileName();

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        String filePath = uploadPath + File.separator + fileName;
        filePart.write(filePath);

        request.setAttribute("students", studentList);

        RequestDispatcher requestDispatcher =
        request.getRequestDispatcher("studentview.jsp");
        requestDispatcher.forward(request, response);
    }
}
