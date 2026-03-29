package model;

public class LoggedInUser {

	private static Person loggedInUser;

	private LoggedInUser() {
	}

	public static void setLoggedInUser(Person person) {
		loggedInUser = person;
	}

	public static Person getLoggedInUser() {
		return loggedInUser;
	}
}
