<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Workout Planner - Login</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<%
	String message = request.getAttribute("message") != null ? request.getAttribute("message").toString() : null;
	String success = request.getAttribute("success") != null ? request.getAttribute("success").toString() : null;
%>

<div class="container py-5">
	<div class="row justify-content-center">
		<div class="col-lg-6">
			<div class="card shadow-sm">
				<div class="card-body p-4 p-md-5">
					<h1 class="h3 text-center mb-4">Workout Planner</h1>

					<% if (message != null) { %>
						<div class="alert alert-danger" role="alert"><%= message %></div>
					<% } %>
					<% if (success != null) { %>
						<div class="alert alert-success" role="alert"><%= success %></div>
					<% } %>

					<form action="login" method="post" id="loginForm">
						<div class="mb-3">
							<label class="form-label" for="accountType">Account Type</label>
							<select class="form-select" id="accountType">
								<option value="student" selected>Student</option>
								<option value="trainer">Trainer</option>
							</select>
						</div>

						<div class="mb-3" id="registrationGroup">
							<label class="form-label" for="registrationNumber">Registration Number</label>
							<input type="text" class="form-control" id="registrationNumber" name="registrationNumber">
						</div>

						<div class="mb-3 d-none" id="cboGroup">
							<label class="form-label" for="cbo">CBO</label>
							<input type="text" class="form-control" id="cbo" name="cbo">
						</div>

						<div class="mb-4">
							<label class="form-label" for="password">Password</label>
							<input type="password" class="form-control" id="password" name="password" required>
						</div>

						<button class="btn btn-primary w-100" type="submit">Sign In</button>
					</form>

					<hr class="my-4">
					<div class="d-flex justify-content-between gap-2">
						<a href="registerStudent.jsp" class="btn btn-outline-primary w-100">Register Student</a>
						<a href="registerTrainer.jsp" class="btn btn-outline-secondary w-100">Register Trainer</a>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>

<script>
	const accountType = document.getElementById('accountType');
	const registrationGroup = document.getElementById('registrationGroup');
	const cboGroup = document.getElementById('cboGroup');
	const registrationInput = document.getElementById('registrationNumber');
	const cboInput = document.getElementById('cbo');

	function toggleLoginMode() {
		const trainerMode = accountType.value === 'trainer';
		registrationGroup.classList.toggle('d-none', trainerMode);
		cboGroup.classList.toggle('d-none', !trainerMode);

		registrationInput.required = !trainerMode;
		cboInput.required = trainerMode;
		if (trainerMode) {
			registrationInput.value = '';
		} else {
			cboInput.value = '';
		}
	}

	accountType.addEventListener('change', toggleLoginMode);
	toggleLoginMode();
</script>
</body>
</html>
