<html>
<head>
<title>Page 1</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container">
<h2>Player Personal Information</h2>

<form action="page2.jsp" method="post">
Full Name:
<input type="text" name="full_name" required>

Date of Birth:
<input type="date" name="dob" required>

Contact Number:
<input type="number" name="contact_number" required>

Email:
<input type="email" name="email" required>

Address:
<textarea name="address" required></textarea>

Nationality:
<input type="text" name="nationality" required>

<button type="submit">Next</button>
</form>
</div>

</body>
</html>