package repository;

import java.util.ArrayList;
import java.util.List;

import javax.persistence.TypedQuery;

import dao.GenericDao;
import model.Student;

public class StudentRepository extends GenericDao<Student, Integer> {

	public Student findByRegistrationNumberAndPassword(String registrationNumber, String password) {
		Student student;
		try {
			TypedQuery<Student> query = em.createQuery(
				"SELECT e FROM Student e WHERE e.registrationNumber = ?1 and e.password = ?2",
				Student.class);
			query.setParameter(1, registrationNumber);
			query.setParameter(2, password);
			student = query.getSingleResult();
		} catch (Exception e) {
			student = null;
		}

		return student;
	}

	public Student findByRegistrationNumber(String registrationNumber) {
		Student student;
		try {
			TypedQuery<Student> query = em.createQuery(
				"SELECT e FROM Student e WHERE e.registrationNumber = ?1",
				Student.class);
			query.setParameter(1, registrationNumber);
			student = query.getSingleResult();
		} catch (Exception e) {
			student = null;
		}

		return student;
	}

	public Student findById(int id) {
		Student student;
		try {
			TypedQuery<Student> query = em.createQuery("SELECT e FROM Student e WHERE e.id = ?1", Student.class);
			query.setParameter(1, id);
			student = query.getSingleResult();
		} catch (Exception e) {
			student = null;
		}

		return student;
	}

	public List<Student> findAllStudents() {
		List<Student> students;
		try {
			TypedQuery<Student> query = em.createQuery("SELECT e FROM Student e", Student.class);
			students = query.getResultList();
		} catch (Exception e) {
			students = new ArrayList<Student>();
		}

		return students;
	}
}
