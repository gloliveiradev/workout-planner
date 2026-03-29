package servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Person;
import model.LoggedInUser;
import repository.StudentRepository;
import repository.TrainerRepository;

@WebServlet({ "/login", "/LoginServlet" })
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public LoginServlet() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		RequestDispatcher dispatcher = request.getRequestDispatcher("/login.jsp");
		dispatcher.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String registrationNumber = request.getParameter("registrationNumber");
		String password = request.getParameter("password");

		if (registrationNumber == null || registrationNumber.trim().isEmpty()) {
			TrainerRepository trainerRepository = new TrainerRepository();
			int cbo = Integer.parseInt(request.getParameter("cbo"));
			Person trainer = trainerRepository.findByCboAndPassword(cbo, password);
			if (trainer == null) {
				request.setAttribute("message", "Invalid trainer CBO or password.");
				request.setAttribute("errorType", "trainer");
				RequestDispatcher dispatcher = request.getRequestDispatcher("/login.jsp");
				dispatcher.forward(request, response);
			} else {
				LoggedInUser.setLoggedInUser(trainer);
				response.sendRedirect("trainerHome.jsp");
			}
		} else {
			StudentRepository studentRepository = new StudentRepository();
			Person student = studentRepository.findByRegistrationNumberAndPassword(registrationNumber, password);
			if (student == null) {
				request.setAttribute("message", "Invalid registration number or password.");
				request.setAttribute("errorType", "student");
				RequestDispatcher dispatcher = request.getRequestDispatcher("/login.jsp");
				dispatcher.forward(request, response);
			} else {
				LoggedInUser.setLoggedInUser(student);
				response.sendRedirect("studentHome.jsp");
			}
		}
	}
}
