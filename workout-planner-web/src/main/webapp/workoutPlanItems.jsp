<%@page import="java.util.List"%>
<%@page import="dao.GenericDao"%>
<%@page import="model.WorkoutPlan"%>
<%@page import="model.WorkoutPlanItem"%>
<%@page import="repository.WorkoutPlanItemRepository"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Workout Plan Items</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<%
	WorkoutPlanItemRepository workoutPlanItemRepository = new WorkoutPlanItemRepository();
	GenericDao<WorkoutPlan, Integer> workoutPlanDao = new GenericDao<WorkoutPlan, Integer>();

	String workoutPlanIdText = request.getAttribute("id").toString();
	int workoutPlanId = Integer.parseInt(workoutPlanIdText);
	WorkoutPlan workoutPlan = workoutPlanDao.findById(WorkoutPlan.class, workoutPlanId).orElse(null);
	List<WorkoutPlanItem> items = workoutPlanItemRepository.findByWorkoutPlan(workoutPlan);
%>

<div class="container py-4">
	<div class="d-flex justify-content-between align-items-center mb-4">
		<h1 class="h4 m-0"><%= workoutPlan.getPlanName() %></h1>
		<a href="studentHome.jsp" class="btn btn-outline-secondary">Back</a>
	</div>

	<ul class="list-group list-group-horizontal-md mb-4">
		<li class="list-group-item flex-fill">Start Date: <%= workoutPlan.getStartDate() %></li>
		<li class="list-group-item flex-fill">End Date: <%= workoutPlan.getEndDate() %></li>
		<li class="list-group-item flex-fill">Trainer: <%= workoutPlan.getTrainer().getName() %></li>
	</ul>

	<div class="card shadow-sm">
		<div class="card-body">
			<div class="table-responsive">
				<table class="table table-striped table-bordered align-middle">
					<thead>
						<tr>
							<th>Exercise</th>
							<th>Description</th>
							<th>Sets</th>
							<th>Repetitions</th>
							<th>Rest Time</th>
							<th>Type</th>
						</tr>
					</thead>
					<tbody>
					<%
					for (WorkoutPlanItem item : items) {
					%>
						<tr>
							<td><%= item.getExercise().getName() %></td>
							<td><%= item.getExercise().getDescription() %></td>
							<td><%= item.getSets() %></td>
							<td><%= item.getRepetitions() %></td>
							<td><%= item.getRestTime() %> seconds</td>
							<td><%= item.getExercise().getExerciseType() %></td>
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
