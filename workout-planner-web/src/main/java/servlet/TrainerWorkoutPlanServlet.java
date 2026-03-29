package servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.GenericDao;
import model.WorkoutPlanItem;
import model.WorkoutPlan;
import repository.WorkoutPlanItemRepository;

@WebServlet({ "/trainer-workout-plan", "/TrainerWorkoutPlanServlet" })
public class TrainerWorkoutPlanServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public TrainerWorkoutPlanServlet() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		GenericDao<WorkoutPlan, Integer> workoutPlanDao = new GenericDao<WorkoutPlan, Integer>();
		GenericDao<WorkoutPlanItem, Integer> workoutPlanItemDao = new GenericDao<WorkoutPlanItem, Integer>();
		WorkoutPlanItemRepository workoutPlanItemRepository = new WorkoutPlanItemRepository();

		int workoutPlanId = Integer.parseInt(request.getParameter("id"));
		WorkoutPlan workoutPlan = workoutPlanDao.findById(WorkoutPlan.class, workoutPlanId).orElse(null);
		if (workoutPlan == null) {
			response.sendRedirect("workoutPlansIndex.jsp");
			return;
		}

		List<WorkoutPlanItem> items = workoutPlanItemRepository.findByWorkoutPlan(workoutPlan);
		for (WorkoutPlanItem item : items) {
			WorkoutPlanItem itemToDelete = workoutPlanItemDao.findById(WorkoutPlanItem.class, item.getId()).orElse(null);
			if (itemToDelete != null) {
				workoutPlanItemDao.delete(itemToDelete);
			}
		}

		workoutPlanDao.delete(workoutPlan);
		response.sendRedirect(("workoutPlansIndex.jsp"));
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}
}
