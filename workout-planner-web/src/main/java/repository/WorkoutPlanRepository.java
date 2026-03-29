package repository;

import java.util.ArrayList;
import java.util.List;

import javax.persistence.TypedQuery;

import dao.GenericDao;
import model.Student;
import model.Trainer;
import model.WorkoutPlan;

public class WorkoutPlanRepository extends GenericDao<WorkoutPlan, Integer> {

	public List<WorkoutPlan> findWorkoutPlansByStudent(Student student) {
		List<WorkoutPlan> workoutPlans = new ArrayList<WorkoutPlan>();
		try {
			TypedQuery<WorkoutPlan> query = em.createQuery(
				"SELECT e FROM WorkoutPlan e WHERE e.student = ?1",
				WorkoutPlan.class);
			query.setParameter(1, student);
			workoutPlans = query.getResultList();
		} catch (Exception e) {
			workoutPlans = new ArrayList<WorkoutPlan>();
		}

		return workoutPlans;
	}

	public List<WorkoutPlan> findWorkoutPlansByTrainer(Trainer trainer) {
		List<WorkoutPlan> workoutPlans = new ArrayList<WorkoutPlan>();
		try {
			TypedQuery<WorkoutPlan> query = em.createQuery(
				"SELECT e FROM WorkoutPlan e WHERE e.trainer = ?1",
				WorkoutPlan.class);
			query.setParameter(1, trainer);
			workoutPlans = query.getResultList();
		} catch (Exception e) {
			workoutPlans = new ArrayList<WorkoutPlan>();
		}

		return workoutPlans;
	}
}
