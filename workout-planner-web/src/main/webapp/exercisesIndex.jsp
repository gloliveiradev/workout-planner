<%@page import="java.util.List"%>
<%@page import="model.Exercise"%>
<%@page import="dao.GenericDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Exercises</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<%
	GenericDao<Exercise, Integer> exerciseDao = new GenericDao<Exercise, Integer>();
	List<Exercise> exercises = exerciseDao.findAll(Exercise.class);
	String error = request.getAttribute("error") != null ? request.getAttribute("error").toString() : null;
%>

<div class="container py-4">
	<div class="d-flex justify-content-between align-items-center mb-4">
		<h1 class="h4 m-0">Exercises</h1>
		<div class="d-flex gap-2">
			<a class="btn btn-outline-secondary" href="trainerHome.jsp">Back</a>
			<a class="btn btn-primary" href="createExercise.jsp">New Exercise</a>
		</div>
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
							<th>ID</th>
							<th>Name</th>
							<th>Description</th>
							<th>Type</th>
							<th></th>
							<th></th>
						</tr>
					</thead>
					<tbody>
					<%
					for (Exercise exercise : exercises) {
					%>
						<tr>
							<td><%= exercise.getId() %></td>
							<td><%= exercise.getName() %></td>
							<td><%= exercise.getDescription() %></td>
							<td><%= exercise.getExerciseType() %></td>
							<td><a class="btn btn-sm btn-outline-primary" href="editExercise.jsp?id=<%= exercise.getId() %>">Edit</a></td>
							<td><a class="btn btn-sm btn-outline-danger" href="<%= request.getContextPath() %>/exercise?id=<%= exercise.getId() %>">Delete</a></td>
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
</body>
</html>
