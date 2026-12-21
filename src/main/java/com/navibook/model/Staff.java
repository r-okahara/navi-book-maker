package com.navibook.model;

public class Staff {
	private int id;
	private String staffNo;
	private String name;
	private String pass;

	public Staff(int id, String staffNo, String name, String pass) {
		this.id = id;
		this.staffNo = staffNo;
		this.name = name;
		this.pass = pass;
	}

	public int getId() {
		return id;
	}

	public String getStaffNo() {
		return staffNo;
	}

	public String getName() {
		return name;
	}

	public String getPass() {
		return pass;
	}

}
