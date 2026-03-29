<%@page import="java.util.List"%>
<%@page import="dao.GenericDao"%>
<%@page import="model.Exercise"%>
<%@page import="model.Student"%>
<%@page import="model.Trainer"%>
<%@page import="model.LoggedInUser"%>
<%@page import="model.Person"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Create Workout Plan</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<%
	GenericDao<Student, Integer> studentDao = new GenericDao<Student, Integer>();
	GenericDao<Exercise, Integer> exerciseDao = new GenericDao<Exercise, Integer>();
	Person loggedIn = LoggedInUser.getLoggedInUser();
	Trainer trainer = (Trainer) loggedIn;
	List<Student> students = studentDao.findAll(Student.class);
	List<Exercise> exercises = exerciseDao.findAll(Exercise.class);
%>

<div class="container py-4">
	<div class="d-flex justify-content-between align-items-center mb-4">
		<h1 class="h4 m-0">Create Workout Plan</h1>
		<a class="btn btn-outline-secondary" href="trainerHome.jsp">Back</a>
	</div>

	<div class="card shadow-sm">
		<div class="card-body p-4">
			<form action="workout-plan" method="post">
				<div class="row g-3">
					<div class="col-md-6">
						<label class="form-label" for="name">Plan Name</label>
						<input class="form-control" id="name" type="text" name="name" required>
					</div>
					<div class="col-md-3">
						<label class="form-label" for="startDate">Start Date</label>
						<input class="form-control" id="startDate" type="date" name="startDate" required>
					</div>
					<div class="col-md-3">
						<label class="form-label" for="endDate">End Date</label>
						<input class="form-control" id="endDate" type="date" name="endDate" required>
					</div>

					<div class="col-md-6">
						<label class="form-label" for="studentId">Student</label>
						<select class="form-select" id="studentId" name="studentId">
						<%
						for (Student student : students) {
						%>
							<option value="<%= student.getId() %>"><%= student.getName() %></option>
						<%
						}
						%>
						</select>
					</div>

					<div class="col-md-6">
						<label class="form-label" for="trainerName">Trainer</label>
						<input class="form-control" id="trainerName" type="text" value="<%= trainer.getName() %>" disabled>
						<input type="hidden" name="trainerId" value="<%= trainer.getId() %>">
					</div>
				</div>

				<hr class="my-4">
				<h2 class="h5 mb-3">Exercises</h2>

				<%
				for (Exercise exercise : exercises) {
				%>
					<div class="border rounded p-3 mb-3">
						<div class="form-check mb-3">
							<input class="form-check-input exercise-checkbox" type="checkbox" id="exercise<%= exercise.getId() %>" name="exercise" value="<%= exercise.getId() %>">
							<label class="form-check-label" for="exercise<%= exercise.getId() %>">
								<strong><%= exercise.getName() %></strong> - <%= exercise.getExerciseType() %>
							</label>
						</div>
						<div class="row g-3">
							<div class="col-md-4">
								<label class="form-label" for="repetitions<%= exercise.getId() %>">Repetitions</label>
								<input class="form-control" id="repetitions<%= exercise.getId() %>" name="repetitions" type="number" min="1" disabled>
							</div>
							<div class="col-md-4">
								<label class="form-label" for="sets<%= exercise.getId() %>">Sets</label>
								<input class="form-control" id="sets<%= exercise.getId() %>" name="sets" type="number" min="1" disabled>
							</div>
							<div class="col-md-4">
								<label class="form-label" for="restTime<%= exercise.getId() %>">Rest Time (seconds)</label>
								<input class="form-control" id="restTime<%= exercise.getId() %>" name="restTime" type="number" min="1" disabled>
							</div>
						</div>
					</div>
				<%
				}
				%>

				<button class="btn btn-primary w-100" type="submit">Save Workout Plan</button>
			</form>
		</div>
	</div>
</div>

<script>
	document.querySelectorAll('.exercise-checkbox').forEach((checkbox) => {
		checkbox.addEventListener('change', () => {
			const id = checkbox.value;
			const enabled = checkbox.checked;
			const repetitions = document.getElementById('repetitions' + id);
			const sets = document.getElementById('sets' + id);
			const restTime = document.getElementById('restTime' + id);

			repetitions.disabled = !enabled;
			sets.disabled = !enabled;
			restTime.disabled = !enabled;

			if (!enabled) {
				repetitions.value = '';
				sets.value = '';
				restTime.value = '';
			}
		});
	});
</script>
</body>
</html>
