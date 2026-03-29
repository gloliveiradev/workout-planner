package repository;

import java.util.ArrayList;
import java.util.List;

import javax.persistence.TypedQuery;

import dao.GenericDao;
import model.WorkoutPlan;
import model.WorkoutPlanItem;

public class WorkoutPlanItemRepository extends GenericDao<WorkoutPlanItem, Integer> {

	public List<WorkoutPlanItem> findByWorkoutPlan(WorkoutPlan workoutPlan) {
		List<WorkoutPlanItem> workoutPlanItems = new ArrayList<WorkoutPlanItem>();
		try {
			TypedQuery<WorkoutPlanItem> query = em.createQuery(
				"SELECT e FROM WorkoutPlanItem e WHERE e.workoutPlan = ?1",
				WorkoutPlanItem.class);
			query.setParameter(1, workoutPlan);
			workoutPlanItems = query.getResultList();
		} catch (Exception e) {
			workoutPlanItems = new ArrayList<WorkoutPlanItem>();
		}

		return workoutPlanItems;
	}
}
