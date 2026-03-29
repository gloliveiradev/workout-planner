<%@page import="model.Student"%>
<%@page import="dao.GenericDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Student</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<%
	int studentId = Integer.parseInt(request.getParameter("id"));
	GenericDao<Student, Integer> studentDao = new GenericDao<Student, Integer>();
	Student student = studentDao.findById(Student.class, studentId).orElse(null);
%>

<div class="container py-5">
	<div class="row justify-content-center">
		<div class="col-lg-5">
			<div class="card shadow-sm">
				<div class="card-body p-4">
					<h1 class="h4 mb-4">Edit Student</h1>
					<form action="users" method="post">
						<input type="hidden" name="studentId" value="<%= studentId %>">
						<div class="mb-3">
							<label class="form-label" for="name">Name</label>
							<input class="form-control" id="name" type="text" name="name" value="<%= student.getName() %>" required>
						</div>
						<div class="mb-3">
							<label class="form-label" for="registrationNumber">Registration Number</label>
							<input class="form-control" id="registrationNumber" type="text" name="registrationNumber" value="<%= student.getRegistrationNumber() %>" required>
						</div>
						<div class="mb-3">
							<label class="form-label" for="birthDate">Birth Date</label>
							<input class="form-control" id="birthDate" type="date" name="birthDate" value="<%= student.getBirthDate() %>" required>
						</div>
						<div class="mb-3">
							<label class="form-label" for="plan">Plan</label>
							<input class="form-control" id="plan" type="text" name="plan" value="<%= student.getPlan() %>" required>
						</div>
						<div class="mb-4">
							<label class="form-label" for="password">Password</label>
							<input class="form-control" id="password" type="password" name="password" value="<%= student.getPassword() %>" required>
						</div>
						<div class="d-flex gap-2">
							<a class="btn btn-outline-secondary w-100" href="usersIndex.jsp">Back</a>
							<button class="btn btn-primary w-100" type="submit">Save Changes</button>
						</div>
					</form>
				</div>
			</div>
		</div>
	</div>
</div>
</body>
</html>
