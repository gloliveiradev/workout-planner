<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Trainer Home</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-4">
	<div class="d-flex justify-content-end mb-4">
		<a class="btn btn-outline-secondary" href="login.jsp">Sign Out</a>
	</div>

	<div class="row justify-content-center">
		<div class="col-lg-7">
			<div class="card shadow-sm">
				<div class="card-body p-4">
					<h1 class="h3 text-center mb-4">Trainer Dashboard</h1>
					<div class="d-grid gap-3">
						<a class="btn btn-primary" href="exercisesIndex.jsp">Manage Exercises</a>
						<a class="btn btn-primary" href="workoutPlan.jsp">Create Workout Plan</a>
						<a class="btn btn-primary" href="workoutPlansIndex.jsp">Workout Plans</a>
						<a class="btn btn-primary" href="usersIndex.jsp">Manage Students</a>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>
</body>
</html>
