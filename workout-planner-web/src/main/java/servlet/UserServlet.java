package servlet;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.GenericDao;
import model.Person;
import model.Student;
import model.Trainer;
import model.WorkoutPlan;
import repository.StudentRepository;
import repository.TrainerRepository;
import repository.WorkoutPlanRepository;

@WebServlet({ "/users", "/user-controller", "/UserServlet" })
public class UserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public UserServlet() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		GenericDao<Person, Integer> personDao = new GenericDao<Person, Integer>();
		WorkoutPlanRepository workoutPlanRepository = new WorkoutPlanRepository();

		int id = Integer.parseInt(request.getParameter("id"));
		Person person = personDao.findById(Person.class, id).orElse(null);
		if (person == null) {
			response.sendRedirect("usersIndex.jsp");
			return;
		}
		Student student = (Student) person;
		List<WorkoutPlan> plans = workoutPlanRepository.findWorkoutPlansByStudent(student);

		if (!plans.isEmpty()) {
			request.setAttribute("error", "This student still has workout plans assigned.");
			RequestDispatcher dispatcher = request.getRequestDispatcher("usersIndex.jsp");
			dispatcher.forward(request, response);
		} else {
			personDao.delete(person);
			response.sendRedirect(("usersIndex.jsp"));
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		if (request.getParameter("studentId") == null) {
			String personType = request.getParameter("personType");
			if ("STUDENT".equals(personType)) {
				GenericDao<Student, Integer> studentDao = new GenericDao<Student, Integer>();
				StudentRepository studentRepository = new StudentRepository();
				String registrationNumber = request.getParameter("registrationNumber");

				Person existingStudent = studentRepository.findByRegistrationNumber(registrationNumber);
				if (existingStudent != null) {
					request.setAttribute("message", "This registration number is already assigned to another user.");
					RequestDispatcher dispatcher = request.getRequestDispatcher("/registerStudent.jsp");
					dispatcher.forward(request, response);
					return;
				}

				Student student = new Student();
				student.setRegistrationNumber(registrationNumber);
				student.setName(request.getParameter("name"));
				student.setPlan(request.getParameter("plan"));
				student.setBirthDate(LocalDate.parse(request.getParameter("birthDate")));
				student.setPassword(request.getParameter("password"));

				studentDao.save(student);
				request.setAttribute("success", "Student registered successfully.");
			} else {
				GenericDao<Trainer, Integer> trainerDao = new GenericDao<Trainer, Integer>();
				TrainerRepository trainerRepository = new TrainerRepository();
				int cbo = Integer.parseInt(request.getParameter("cbo"));
				Person existingTrainer = trainerRepository.findByCbo(cbo);
				if (existingTrainer != null) {
					request.setAttribute("message", "This CBO is already assigned to another user.");
					RequestDispatcher dispatcher = request.getRequestDispatcher("/registerTrainer.jsp");
					dispatcher.forward(request, response);
					return;
				}

				Trainer trainer = new Trainer();
				trainer.setName(request.getParameter("name"));
				trainer.setCbo(cbo);
				trainer.setSpecialtyArea(request.getParameter("specialtyArea"));
				trainer.setBirthDate(LocalDate.parse(request.getParameter("birthDate")));
				trainer.setPassword(request.getParameter("password"));

				trainerDao.save(trainer);
				request.setAttribute("success", "Trainer registered successfully.");
			}

			RequestDispatcher dispatcher = request.getRequestDispatcher("/login.jsp");
			dispatcher.forward(request, response);
		} else {
			GenericDao<Student, Integer> studentDao = new GenericDao<Student, Integer>();
			int studentId = Integer.parseInt(request.getParameter("studentId"));
			Student student = new Student();
			student.setId(studentId);
			student.setRegistrationNumber(request.getParameter("registrationNumber"));
			student.setName(request.getParameter("name"));
			student.setPlan(request.getParameter("plan"));
			student.setBirthDate(LocalDate.parse(request.getParameter("birthDate")));
			student.setPassword(request.getParameter("password"));

			studentDao.update(student);
			response.sendRedirect(("usersIndex.jsp"));
		}
	}
}
