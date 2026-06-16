package com.drivesmart.servlet;

import com.drivesmart.dao.SessionDAO;
import com.drivesmart.model.SessionBean;

import javax.servlet.ServletException;
import javax.servlet.RequestDispatcher;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

public class ScheduleServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Call getAllSessions() from DAO
        SessionDAO dao = new SessionDAO();
        List<SessionBean> list = dao.getAllSessions();

        // 2. Set the retrieved list as a request attribute
        request.setAttribute("sessionList", list);

        // 3. Forward to schedule.jsp via RequestDispatcher
        RequestDispatcher dispatcher = request.getRequestDispatcher("schedule.jsp");
        dispatcher.forward(request, response);
    }
}