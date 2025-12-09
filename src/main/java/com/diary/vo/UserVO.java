package com.diary.vo;

public class UserVO {

	private int sidId;
	private String userName;
	private String userId;
	private String userPw;
	private String userTel;
	private String userEmail;
	private String nickName;
	private String adminChk;

	public UserVO() {
    }

	// sidId 없이 생성 (자동 증가)
	public UserVO(String userName, String userId, String userPw, String userTel, String userEmail,
		String nickName, String adminChk) {
		this.userName = userName;
		this.userId = userId;
		this.userPw = userPw;
		this.userTel = userTel;
		this.userEmail = userEmail;
		this.nickName = nickName;
		this.adminChk = adminChk;
	}

	public UserVO(int sidId, String userName, String userId, String userPw, String userTel, String userEmail,
			String nickName, String adminChk) {
		this.sidId = sidId;
		this.userName = userName;
		this.userId = userId;
		this.userPw = userPw;
		this.userTel = userTel;
		this.userEmail = userEmail;
		this.nickName = nickName;
		this.adminChk = adminChk;
	}


	public int getSidId() {
		return this.sidId;
	}

	public void setSidId(int sidId) {
		this.sidId = sidId;
	}

	public String getUserName() {
		return this.userName;
	}

	public void setUserName(String userName) {
		this.userName = userName;
	}

	public String getUserId() {
		return this.userId;
	}

	public void setUserId(String userId) {
		this.userId = userId;
	}

	public String getUserPw() {
		return this.userPw;
	}

	public void setUserPw(String userPw) {
		this.userPw = userPw;
	}

	public String getUserTel() {
		return this.userTel;
	}

	public void setUserTel(String userTel) {
		this.userTel = userTel;
	}

	public String getUserEmail() {
		return this.userEmail;
	}

	public void setUserEmail(String userEmail) {
		this.userEmail = userEmail;
	}

	public String getNickName() {
		return this.nickName;
	}

	public void setNickName(String nickName) {
		this.nickName = nickName;
	}

	public String getAdminChk() {
		return this.adminChk;
	}

	public void setAdminChk(String adminChk) {
		this.adminChk = adminChk;
	}

	public String toString() {
		StringBuilder sb = new StringBuilder();
		sb.append("UserVO [sidId=").append(sidId)
		  .append(", userName=").append(userName)
		  .append(", userId=").append(userId)
		  .append(", userPw=").append(userPw)
		  .append(", userTel=").append(userTel)
		  .append(", userEmail=").append(userEmail)
		  .append(", nickName=").append(nickName)
		  .append(", adminChk=").append(adminChk)
		  .append("]");
		return sb.toString();
	}






    
    

}