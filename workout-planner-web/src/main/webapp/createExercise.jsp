<%@page import="model.ExerciseType"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Create Exercise</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-5">
	<div class="row justify-content-center">
		<div class="col-lg-5">
			<div class="card shadow-sm">
				<div class="card-body p-4">
					<h1 class="h4 mb-4">Create Exercise</h1>
					<form action="exercise-controller" method="post">
						<div class="mb-3">
							<label class="form-label" for="name">Name</label>
							<input type="text" class="form-control" id="name" name="name" required>
						</div>
						<div class="mb-3">
							<label class="form-label" for="description">Description</label>
							<input type="text" class="form-control" id="description" name="description" required>
						</div>
						<div class="mb-4">
							<label class="form-label" for="exerciseType">Exercise Type</label>
							<select class="form-select" id="exerciseType" name="exerciseType">
							<%
							for (ExerciseType exerciseType : ExerciseType.values()) {
							%>
								<option value="<%= exerciseType %>"><%= exerciseType %></option>
							<%
							}
							%>
							</select>
						</div>
						<div class="d-flex gap-2">
							<a class="btn btn-outline-secondary w-100" href="exercisesIndex.jsp">Back</a>
							<button type="submit" class="btn btn-primary w-100">Save</button>
						</div>
					</form>
				</div>
			</div>
		</div>
	</div>
</div>
</body>
</html>
