<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Register Trainer</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<%
	String message = request.getAttribute("message") != null ? request.getAttribute("message").toString() : null;
%>

<div class="container py-5">
	<div class="row justify-content-center">
		<div class="col-lg-5">
			<div class="card shadow-sm">
				<div class="card-body p-4">
					<h1 class="h4 mb-4">Register Trainer</h1>
					<% if (message != null) { %>
						<div class="alert alert-danger" role="alert"><%= message %></div>
					<% } %>

					<form action="users" method="post">
						<input type="hidden" name="personType" value="TRAINER">
						<div class="mb-3">
							<label class="form-label" for="name">Name</label>
							<input class="form-control" type="text" id="name" name="name" required>
						</div>
						<div class="mb-3">
							<label class="form-label" for="cbo">CBO</label>
							<input class="form-control" type="text" id="cbo" name="cbo" required>
						</div>
						<div class="mb-3">
							<label class="form-label" for="birthDate">Birth Date</label>
							<input class="form-control" type="date" id="birthDate" name="birthDate" required>
						</div>
						<div class="mb-3">
							<label class="form-label" for="specialtyArea">Specialty Area</label>
							<input class="form-control" type="text" id="specialtyArea" name="specialtyArea" required>
						</div>
						<div class="mb-4">
							<label class="form-label" for="password">Password</label>
							<input class="form-control" type="password" id="password" name="password" required>
						</div>
						<div class="d-flex gap-2">
							<a class="btn btn-outline-secondary w-100" href="login.jsp">Back</a>
							<button class="btn btn-primary w-100" type="submit">Save</button>
						</div>
					</form>
				</div>
			</div>
		</div>
	</div>
</div>
</body>
</html>
