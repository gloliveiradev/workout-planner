package repository;

import javax.persistence.TypedQuery;

import dao.GenericDao;
import model.Trainer;

public class TrainerRepository extends GenericDao<Trainer, Integer> {

	public Trainer findByCboAndPassword(int cbo, String password) {
		Trainer trainer;
		try {
			TypedQuery<Trainer> query = em.createQuery(
				"SELECT e FROM Trainer e WHERE e.cbo = ?1 and e.password = ?2",
				Trainer.class);
			query.setParameter(1, cbo);
			query.setParameter(2, password);
			trainer = query.getSingleResult();
		} catch (Exception e) {
			trainer = null;
		}

		return trainer;
	}

	public Trainer findByCbo(int cbo) {
		Trainer trainer;
		try {
			TypedQuery<Trainer> query = em.createQuery("SELECT e FROM Trainer e WHERE e.cbo = ?1", Trainer.class);
			query.setParameter(1, cbo);
			trainer = query.getSingleResult();
		} catch (Exception e) {
			trainer = null;
		}

		return trainer;
	}

	public Trainer findById(int id) {
		Trainer trainer;
		try {
			TypedQuery<Trainer> query = em.createQuery("SELECT e FROM Trainer e WHERE e.id = ?1", Trainer.class);
			query.setParameter(1, id);
			trainer = query.getSingleResult();
		} catch (Exception e) {
			trainer = null;
		}

		return trainer;
	}
}
