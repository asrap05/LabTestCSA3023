<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>DriveSmart Academy</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <%@ include file="header.html" %>

    <main class="ds-main">
        <section class="ds-hero">
            <h1>Welcome to DriveSmart Academy</h1>
            <p>Malaysia's trusted driving training centre.<br>
               Book your session today and get road-ready with confidence.</p>

            <div class="ds-hero__buttons">
                <a href="book_session.jsp"  class="btn btn--primary">📋 Book a Session</a>
                <a href="ScheduleServlet"   class="btn btn--secondary">📅 View Schedule Dashboard</a>
            </div>
        </section>

        <section class="ds-features">
            <div class="ds-feature-card">
                <span class="ds-feature-card__icon">🚗</span>
                <h3>Manual Car</h3>
                <p>Learn the art of manual transmission driving.</p>
            </div>
            <div class="ds-feature-card">
                <span class="ds-feature-card__icon">🚙</span>
                <h3>Automatic Car</h3>
                <p>Smooth and stress-free automatic lessons.</p>
            </div>
            <div class="ds-feature-card">
                <span class="ds-feature-card__icon">🏍️</span>
                <h3>Motorcycle</h3>
                <p>Expert motorcycle training for all levels.</p>
            </div>
        </section>
    </main>

    <%@ include file="footer.jsp" %>

</body>
</html>