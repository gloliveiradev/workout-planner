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
import model.Exercise;
import model.Student;
import model.Trainer;
import model.WorkoutPlan;
import model.WorkoutPlanItem;
import repository.StudentRepository;
import repository.WorkoutPlanItemRepository;
import repository.TrainerRepository;

@WebServlet({ "/workout-plan", "/WorkoutPlanServlet" })
public class WorkoutPlanServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public WorkoutPlanServlet() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		WorkoutPlanItemRepository workoutPlanItemRepository = new WorkoutPlanItemRepository();
		GenericDao<WorkoutPlan, Integer> workoutPlanDao = new GenericDao<WorkoutPlan, Integer>();

		int id = Integer.parseInt(request.getParameter("id"));
		WorkoutPlan workoutPlan = workoutPlanDao.findById(WorkoutPlan.class, id).orElse(null);
		if (workoutPlan == null) {
			response.sendRedirect("studentHome.jsp");
			return;
		}
		List<WorkoutPlanItem> items = workoutPlanItemRepository.findByWorkoutPlan(workoutPlan);

		if (items.isEmpty()) {
			request.setAttribute("error", "This workout plan does not contain exercises.");
			RequestDispatcher dispatcher = request.getRequestDispatcher("/studentHome.jsp");
			dispatcher.forward(request, response);
		} else {
			request.setAttribute("id", Integer.toString(id));
			RequestDispatcher dispatcher = request.getRequestDispatcher("/workoutPlanItems.jsp");
			dispatcher.forward(request, response);
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		StudentRepository studentRepository = new StudentRepository();
		TrainerRepository trainerRepository = new TrainerRepository();
		GenericDao<WorkoutPlan, Integer> workoutPlanDao = new GenericDao<WorkoutPlan, Integer>();
		GenericDao<Exercise, Integer> exerciseDao = new GenericDao<Exercise, Integer>();
		GenericDao<WorkoutPlanItem, Integer> workoutPlanItemDao = new GenericDao<WorkoutPlanItem, Integer>();

		WorkoutPlan workoutPlan = new WorkoutPlan();
		WorkoutPlanItem workoutPlanItem;

		int studentId = Integer.parseInt(request.getParameter("studentId"));
		int trainerId = Integer.parseInt(request.getParameter("trainerId"));
		Student student = studentRepository.findById(studentId);
		Trainer trainer = trainerRepository.findById(trainerId);
		if (student == null || trainer == null) {
			response.sendRedirect("trainerHome.jsp");
			return;
		}

		workoutPlan.setStudent(student);
		workoutPlan.setPlanName(request.getParameter("name"));
		workoutPlan.setStartDate(LocalDate.parse(request.getParameter("startDate")));
		workoutPlan.setEndDate(LocalDate.parse(request.getParameter("endDate")));
		workoutPlan.setTrainer(trainer);
		workoutPlan = workoutPlanDao.saveReturnId(workoutPlan);

		String[] listExercises = request.getParameterValues("exercise");
		String[] listSets = request.getParameterValues("sets");
		String[] listRepetitions = request.getParameterValues("repetitions");
		String[] listRestTime = request.getParameterValues("restTime");
		if (listExercises == null || listSets == null || listRepetitions == null || listRestTime == null) {
			response.sendRedirect("workoutPlan.jsp");
			return;
		}

		for (int i = 0; i < listExercises.length; i++) {
			Exercise exercise = exerciseDao.findById(Exercise.class, Integer.parseInt(listExercises[i])).orElse(null);
			if (exercise == null) {
				continue;
			}

			workoutPlanItem = new WorkoutPlanItem();
			workoutPlanItem.setWorkoutPlan(workoutPlan);
			workoutPlanItem.setExercise(exercise);
			workoutPlanItem.setRepetitions(Integer.parseInt(listRepetitions[i]));
			workoutPlanItem.setSets(Integer.parseInt(listSets[i]));
			workoutPlanItem.setRestTime(Integer.parseInt(listRestTime[i]));
			workoutPlanItemDao.save(workoutPlanItem);
		}

		response.sendRedirect("trainerHome.jsp");
	}
}
