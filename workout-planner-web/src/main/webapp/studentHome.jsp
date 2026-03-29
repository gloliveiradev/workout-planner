<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Student"%>
<%@page import="model.Person"%>
<%@page import="model.LoggedInUser"%>
<%@page import="model.WorkoutPlan"%>
<%@page import="repository.WorkoutPlanRepository"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Home</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<%
	Person loggedPerson = LoggedInUser.getLoggedInUser();
	Student student = (Student) loggedPerson;
	WorkoutPlanRepository workoutPlanRepository = new WorkoutPlanRepository();
	List<WorkoutPlan> workoutPlans = new ArrayList<WorkoutPlan>();
	workoutPlans = workoutPlanRepository.findWorkoutPlansByStudent(student);

	String error = request.getAttribute("error") != null ? request.getAttribute("error").toString() : null;
%>

<div class="container py-4">
	<div class="d-flex justify-content-between align-items-center mb-4">
		<h1 class="h4 m-0">Welcome, <%= student.getName() %></h1>
		<a class="btn btn-outline-secondary" href="login.jsp">Sign Out</a>
	</div>

	<% if (error != null) { %>
		<div class="alert alert-warning" role="alert"><%= error %></div>
	<% } %>

	<% if (workoutPlans.isEmpty()) { %>
		<div class="alert alert-info" role="alert">You do not have workout plans yet.</div>
	<% } else { %>
		<div class="card shadow-sm">
			<div class="card-body">
				<h2 class="h5 mb-3">Your Workout Plans</h2>
				<div class="table-responsive">
					<table class="table table-striped table-hover align-middle">
						<thead>
							<tr>
								<th>Plan</th>
								<th>Start Date</th>
								<th>End Date</th>
								<th>Trainer</th>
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
								<td><%= workoutPlan.getTrainer().getName() %></td>
								<td>
									<a class="btn btn-sm btn-outline-primary" href="<%= request.getContextPath() %>/workout-plan?id=<%= workoutPlan.getId() %>">View Items</a>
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
	<% } %>
</div>
</body>
</html>
