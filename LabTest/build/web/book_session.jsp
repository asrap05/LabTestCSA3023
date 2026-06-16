<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Book a Session - DriveSmart Academy</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <%@ include file="header.html" %>

    <main class="ds-main">
        <div class="ds-form-container">
            <h2>📋 Book a Training Session</h2>
            <p>Fill in your details below to reserve your slot.</p>

            <form method="POST" action="BookSessionServlet" class="ds-form">

                <div class="ds-form__group">
                    <label for="studentName">Student Name</label>
                    <input type="text"
                           id="studentName"
                           name="studentName"
                           placeholder="e.g. Ahmad Faris"
                           required>
                </div>

                <div class="ds-form__group">
                    <label for="branchLocation">Branch Location</label>
                    <select id="branchLocation" name="branchLocation" required>
                        <option value="" disabled selected>-- Select Branch --</option>
                        <option value="Johor">Johor</option>
                        <option value="Kedah">Kedah</option>
                        <option value="Kelantan">Kelantan</option>
                        <option value="Melaka">Melaka</option>
                        <option value="Negeri Sembilan">Negeri Sembilan</option>
                        <option value="Pahang">Pahang</option>
                        <option value="Perak">Perak</option>
                        <option value="Perlis">Perlis</option>
                        <option value="Pulau Pinang">Pulau Pinang</option>
                        <option value="Selangor">Selangor</option>
                        <option value="Sabah">Sabah</option>
                        <option value="Sarawak">Sarawak</option>
                        <option value="Terengganu">Terengganu</option>
                        <option value="Kuala Lumpur">Kuala Lumpur</option>
                    </select>
                </div>

                <div class="ds-form__group">
                    <label for="lessonType">Lesson Type</label>
                    <select id="lessonType" name="lessonType" required>
                        <option value="" disabled selected>-- Select Lesson --</option>
                        <option value="Manual Car">Manual Car</option>
                        <option value="Automatic Car">Automatic Car</option>
                        <option value="Motorcycle">Motorcycle</option>
                    </select>
                </div>

                <div class="ds-form__actions">
                    <button type="submit" class="btn btn--primary">✅ Confirm Booking</button>
                    <a href="index.jsp" class="btn btn--ghost">← Back to Home</a>
                </div>

            </form>
        </div>
    </main>

    <%@ include file="footer.jsp" %>

</body>
</html>