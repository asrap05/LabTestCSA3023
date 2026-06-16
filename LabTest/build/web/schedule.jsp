<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.drivesmart.model.SessionBean" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Schedule Dashboard - DriveSmart Academy</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <%@ include file="header.html" %>

    <main class="ds-main">
        <div class="ds-schedule-container">
            <div class="ds-schedule-header">
                <h2>📅 Training Schedule Dashboard</h2>
                <a href="book_session.jsp" class="btn btn--primary">+ New Booking</a>
            </div>

            <c:choose>
                <c:when test="${empty sessionList}">
                    <div class="ds-empty">
                        <p>No sessions booked yet. <a href="book_session.jsp">Book the first one!</a></p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="ds-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Session ID</th>
                                <th>Student Name</th>
                                <th>Branch Location</th>
                                <th>Lesson Type</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="session" items="${sessionList}" varStatus="loop">
                                <tr>
                                    <td>${loop.count}</td>
                                    <td>${session.sessionId}</td>
                                    <td>${session.studentName}</td>
                                    <td>${session.branchLocation}</td>
                                    <td>${session.lessonType}</td>
                                    <td>
                                        <span class="ds-badge ds-badge--${session.status == 'Completed' ? 'green' : 'blue'}">
                                            ${session.status}
                                        </span>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                    <p class="ds-table-info">
                        Total sessions: <strong>${sessionList.size()}</strong>
                        &nbsp;|&nbsp; Sorted by Branch Location (A–Z)
                    </p>
                </c:otherwise>
            </c:choose>
        </div>
    </main>

    <%@ include file="footer.jsp" %>

</body>
</html>