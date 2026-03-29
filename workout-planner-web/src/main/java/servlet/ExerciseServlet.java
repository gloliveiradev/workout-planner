package servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.GenericDao;
import model.Exercise;
import model.ExerciseType;

@WebServlet({ "/exercise", "/exercise-controller", "/ExerciseServlet" })
public class ExerciseServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public ExerciseServlet() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		GenericDao<Exercise, Integer> exerciseDao = new GenericDao<Exercise, Integer>();
		int exerciseId = Integer.parseInt(request.getParameter("id"));
		Exercise exerciseToDelete = exerciseDao.findById(Exercise.class, exerciseId).orElse(null);
		if (exerciseToDelete == null) {
			response.sendRedirect("exercisesIndex.jsp");
			return;
		}

		try {
			exerciseDao.delete(exerciseToDelete);
			response.sendRedirect("exercisesIndex.jsp");
		} catch (Exception e) {
			request.setAttribute("error", "This exercise is linked to one or more workout plans.");
			RequestDispatcher dispatcher = request.getRequestDispatcher("exercisesIndex.jsp");
			dispatcher.forward(request, response);
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		GenericDao<Exercise, Integer> exerciseDao = new GenericDao<Exercise, Integer>();

		if (request.getParameter("exerciseId") == null) {
			Exercise exercise = fillExerciseFromRequest(request);
			exerciseDao.save(exercise);
		} else {
			int exerciseId = Integer.parseInt(request.getParameter("exerciseId"));
			Exercise exerciseToUpdate = fillExerciseFromRequest(request);
			exerciseToUpdate.setId(exerciseId);
			exerciseDao.update(exerciseToUpdate);
		}

		response.sendRedirect("exercisesIndex.jsp");
	}

	private Exercise fillExerciseFromRequest(HttpServletRequest request) {
		Exercise exercise = new Exercise();
		exercise.setName(request.getParameter("name"));
		exercise.setDescription(request.getParameter("description"));
		exercise.setExerciseType(ExerciseType.valueOf(request.getParameter("exerciseType")));
		return exercise;
	}
}
