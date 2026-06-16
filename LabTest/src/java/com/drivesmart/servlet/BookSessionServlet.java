package com.drivesmart.servlet;

import com.drivesmart.dao.SessionDAO;
import com.drivesmart.model.SessionBean;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;

public class BookSessionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Retrieve parameters from the HTML form
        String studentName    = request.getParameter("studentName");
        String branchLocation = request.getParameter("branchLocation");
        String lessonType     = request.getParameter("lessonType");

        // 2. Instantiate SessionBean, set values, default status = "Booked"
        SessionBean session = new SessionBean();
        session.setStudentName(studentName);
        session.setBranchLocation(branchLocation);
        session.setLessonType(lessonType);
        session.setStatus("Booked");

        // 3. Pass object to SessionDAO to save in database
        SessionDAO dao = new SessionDAO();
        dao.bookSession(session);

        // 4. On success, redirect to ScheduleServlet
        response.sendRedirect("ScheduleServlet");
    }
}