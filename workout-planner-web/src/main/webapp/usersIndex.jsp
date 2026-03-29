<%@page import="java.util.List"%>
<%@page import="model.Student"%>
<%@page import="repository.StudentRepository"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Students</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<%
	StudentRepository studentRepository = new StudentRepository();
	List<Student> students = studentRepository.findAllStudents();
	String error = request.getAttribute("error") != null ? request.getAttribute("error").toString() : null;
%>

<div class="container py-4">
	<div class="d-flex justify-content-between align-items-center mb-4">
		<h1 class="h4 m-0">Registered Students</h1>
		<a class="btn btn-outline-secondary" href="trainerHome.jsp">Back</a>
	</div>

	<% if (error != null) { %>
		<div class="alert alert-warning" role="alert"><%= error %></div>
	<% } %>

	<div class="card shadow-sm">
		<div class="card-body">
			<div class="table-responsive">
				<table class="table table-striped table-hover align-middle">
					<thead>
						<tr>
							<th>Name</th>
							<th>Birth Date</th>
							<th>Registration Number</th>
							<th>Plan</th>
							<th></th>
							<th></th>
						</tr>
					</thead>
					<tbody>
					<%
					for (Student student : students) {
					%>
						<tr>
							<td><%= student.getName() %></td>
							<td><%= student.getBirthDate() %></td>
							<td><%= student.getRegistrationNumber() %></td>
							<td><%= student.getPlan() %></td>
							<td>
								<a class="btn btn-sm btn-outline-primary" href="editStudent.jsp?id=<%= student.getId() %>">Edit</a>
							</td>
							<td>
								<button class="btn btn-sm btn-outline-danger" onclick="deleteStudent(<%= student.getId() %>)">Delete</button>
							</td>
						</tr>
					<%
					}
					%>
					</tbody>
				</table>
			</div>
		</div>
	</div>
</div>

<script>
	function deleteStudent(id) {
		const shouldDelete = window.confirm('Are you sure you want to delete this student?');
		if (shouldDelete) {
			window.location.href = '<%= request.getContextPath() %>/users?id=' + id;
		}
	}
</script>
</body>
</html>
