package com.diary.vo;

import java.sql.Timestamp;

public class UserVO {

	private int sidId;
	private String usersName;
	private String usersId;
	private String usersPw;
	private String usersTEL;
	private String usersEmail;
	private String nickName;
	private Timestamp regId;
	private String adminChk;

	public UserVO() {
    }

	// sidId 없이 생성 (자동 증가)
	public UserVO(String usersName, String usersId, String usersPw, String usersTEL, String usersEmail,
			String nickName, Timestamp regId, String adminChk) {
		this.usersName = usersName;
		this.usersId = usersId;
		this.usersPw = usersPw;
		this.usersTEL = usersTEL;
		this.usersEmail = usersEmail;
		this.nickName = nickName;
		this.regId = regId;
		this.adminChk = adminChk;
	}

	public UserVO(int sidId, String usersName, String usersId, String usersPw, String usersTEL, String usersEmail,
			String nickName, Timestamp regId,  String adminChk) {
		this.sidId = sidId;
		this.usersName = usersName;
		this.usersId = usersId;
		this.usersPw = usersPw;
		this.usersTEL = usersTEL;
		this.usersEmail = usersEmail;
		this.nickName = nickName;
		this.regId = regId;
		this.adminChk = adminChk;
	}


	public int getSidId() {
		return this.sidId;
	}

	public void setSidId(int sidId) {
		this.sidId = sidId;
	}

	public String getUsersName() {
		return this.usersName;
	}

	public void setUsersName(String usersName) {
		this.usersName = usersName;
	}

	public String getUsersId() {
		return this.usersId;
	}

	public void setUsersId(String usersId) {
		this.usersId = usersId;
	}

	public String getUsersPw() {
		return this.usersPw;
	}

	public void setUsersPw(String usersPw) {
		this.usersPw = usersPw;
	}

	public String getUsersTEL() {
		return this.usersTEL;
	}

	public void setUsersTEL(String usersTEL) {
		this.usersTEL = usersTEL;
	}

	public String getUsersEmail() {
		return this.usersEmail;
	}

	public void setUsersEmail(String usersEmail) {
		this.usersEmail = usersEmail;
	}

	public String getNickName() {
		return this.nickName;
	}

	public void setNickName(String nickName) {
		this.nickName = nickName;
	}

	public Timestamp getRegId() {
		return this.regId;
	}

	public void setRegId(Timestamp regId) {
		this.regId = regId;
	}

	public String getAdminChk() {
		return this.adminChk;
	}

	public void setAdminChk(String adminChk) {
		this.adminChk = adminChk;
	}






    
    

}