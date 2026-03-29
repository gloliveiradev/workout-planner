<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Person"%>
<%@page import="model.LoggedInUser"%>
<%@page import="model.Trainer"%>
<%@page import="model.WorkoutPlan"%>
<%@page import="repository.WorkoutPlanRepository"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Workout Plans</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<%
	Person loggedPerson = LoggedInUser.getLoggedInUser();
	Trainer trainer = (Trainer) loggedPerson;
	WorkoutPlanRepository workoutPlanRepository = new WorkoutPlanRepository();
	List<WorkoutPlan> workoutPlans = new ArrayList<WorkoutPlan>();
	workoutPlans = workoutPlanRepository.findWorkoutPlansByTrainer(trainer);
%>

<div class="container py-4">
	<div class="d-flex justify-content-between align-items-center mb-4">
		<h1 class="h4 m-0">Workout Plans Created by You</h1>
		<a class="btn btn-outline-secondary" href="trainerHome.jsp">Back</a>
	</div>

	<div class="card shadow-sm">
		<div class="card-body">
			<div class="table-responsive">
				<table class="table table-striped table-hover align-middle">
					<thead>
						<tr>
							<th>Plan</th>
							<th>Start Date</th>
							<th>End Date</th>
							<th>Student</th>
							<th></th>
						</tr>
					</thead>
					<tbody>
					<%
					for (WorkoutPlan workoutPlan : workoutPlans) {
					%>
						<tr>
							<td><%= workoutPlan.getPlanName() %></td>
							<td><%= workoutPlan.getStartDate() %></td>
							<td><%= workoutPlan.getEndDate() %></td>
							<td><%= workoutPlan.getStudent().getName() %></td>
							<td>
								<button class="btn btn-sm btn-outline-danger" onclick="deleteWorkoutPlan(<%= workoutPlan.getId() %>)">Delete</button>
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
	function deleteWorkoutPlan(id) {
		const shouldDelete = window.confirm('Are you sure you want to delete this workout plan?');
		if (shouldDelete) {
			window.location.href = '<%= request.getContextPath() %>/trainer-workout-plan?id=' + id;
		}
	}
</script>
</body>
</html>
