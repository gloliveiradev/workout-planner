<%@page import="model.ExerciseType"%>
<%@page import="model.Exercise"%>
<%@page import="dao.GenericDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Exercise</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<%
	int exerciseId = Integer.parseInt(request.getParameter("id"));
	GenericDao<Exercise, Integer> exerciseDao = new GenericDao<Exercise, Integer>();
	Exercise exercise = exerciseDao.findById(Exercise.class, exerciseId).orElse(null);
%>

<div class="container py-5">
	<div class="row justify-content-center">
		<div class="col-lg-5">
			<div class="card shadow-sm">
				<div class="card-body p-4">
					<h1 class="h4 mb-4">Edit Exercise</h1>
					<form action="exercise" method="post">
						<input type="hidden" name="exerciseId" value="<%= exerciseId %>">
						<div class="mb-3">
							<label class="form-label" for="name">Name</label>
							<input class="form-control" id="name" type="text" name="name" value="<%= exercise.getName() %>" required>
						</div>
						<div class="mb-3">
							<label class="form-label" for="description">Description</label>
							<input class="form-control" id="description" type="text" name="description" value="<%= exercise.getDescription() %>" required>
						</div>
						<div class="mb-4">
							<label class="form-label" for="exerciseType">Exercise Type</label>
							<select class="form-select" id="exerciseType" name="exerciseType">
							<%
							for (ExerciseType exerciseType : ExerciseType.values()) {
								boolean selected = exerciseType.equals(exercise.getExerciseType());
							%>
								<option value="<%= exerciseType %>" <%= selected ? "selected" : "" %>><%= exerciseType %></option>
							<%
							}
							%>
							</select>
						</div>
						<div class="d-flex gap-2">
							<a class="btn btn-outline-secondary w-100" href="exercisesIndex.jsp">Back</a>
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
