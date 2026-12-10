package com.navibook.model;

import java.sql.Timestamp;

public class NaviBook {
	private int id;
	private String userNumber;
	private String userName;
	private String userKana;
	private String diseaseName;
	private String handbookType;
	private String handbookGrade;
	private String hospitalFreq;
	private String otherNotes;
	private String strengths;
	private String workIssue;
	private String commIssue;
	private String instIssue;
	private String healthIssue;
	private String otherRequests;
	private String difficultTasks;
	private String staffComment;
	private String staffMemo;
	private Timestamp updatedAt;

	
	public NaviBook() {	
	}

	public int getId() {
		return id;
	}

	public String getUserNumber() {
		return userNumber;
	}

	public String getUserName() {
		return userName;
	}

	public String getUserKana() {
		return userKana;
	}

	public String getDiseaseName() {
		return diseaseName;
	}

	public String getHandbookType() {
		return handbookType;
	}

	public String getHandbookGrade() {
		return handbookGrade;
	}

	public String getHospitalFreq() {
		return hospitalFreq;
	}

	public String getOtherNotes() {
		return otherNotes;
	}

	public String getStrengths() {
		return strengths;
	}

	public String getWorkIssue() {
		return workIssue;
	}

	public String getCommIssue() {
		return commIssue;
	}

	public String getInstIssue() {
		return instIssue;
	}

	public String getHealthIssue() {
		return healthIssue;
	}

	public String getOtherRequests() {
		return otherRequests;
	}

	public String getDifficultTasks() {
		return difficultTasks;
	}

	public String getStaffComment() {
		return staffComment;
	}

	public String getStaffMemo() {
		return staffMemo;
	}

	public Timestamp getUpdatedAt() {
		return updatedAt;
	}

	public void setId(int id) {
		this.id = id;
	}

	public void setUserNumber(String userNumber) {
		this.userNumber = userNumber;
	}

	public void setUserName(String userName) {
		this.userName = userName;
	}

	public void setUserKana(String userKana) {
		this.userKana = userKana;
	}

	public void setDiseaseName(String diseaseName) {
		this.diseaseName = diseaseName;
	}

	public void setHandbookType(String handbookType) {
		this.handbookType = handbookType;
	}

	public void setHandbookGrade(String handbookGrade) {
		this.handbookGrade = handbookGrade;
	}

	public void setHospitalFreq(String hospitalFreq) {
		this.hospitalFreq = hospitalFreq;
	}

	public void setOtherNotes(String otherNotes) {
		this.otherNotes = otherNotes;
	}

	public void setStrengths(String strengths) {
		this.strengths = strengths;
	}

	public void setWorkIssue(String workIssue) {
		this.workIssue = workIssue;
	}

	public void setCommIssue(String commIssue) {
		this.commIssue = commIssue;
	}

	public void setInstIssue(String instIssue) {
		this.instIssue = instIssue;
	}

	public void setHealthIssue(String healthIssue) {
		this.healthIssue = healthIssue;
	}

	public void setOtherRequests(String otherRequests) {
		this.otherRequests = otherRequests;
	}

	public void setDifficultTasks(String difficultTasks) {
		this.difficultTasks = difficultTasks;
	}

	public void setStaffComment(String staffComment) {
		this.staffComment = staffComment;
	}

	public void setStaffMemo(String staffMemo) {
		this.staffMemo = staffMemo;
	}

	public void setUpdatedAt(Timestamp updatedAt) {
		this.updatedAt = updatedAt;
	}

}
