package com.diary.vo;

public class UserVO {

	private String userId;
	private String userName;
	private String userPw;
	private String userTel;
	private String userEmail;
	private String nickName;
	private String adminChk;

	public UserVO() {
    }

	public UserVO(String userId, String userName, String userPw, String userTel, String userEmail,
		String nickName, String adminChk) {
		this.userId = userId;
		this.userName = userName;
		this.userPw = userPw;
		this.userTel = userTel;
		this.userEmail = userEmail;
		this.nickName = nickName;
		this.adminChk = adminChk;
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
		sb.append("UserVO [");
		sb.append("userId=").append(userId).append(", ");
		sb.append("userName=").append(userName).append(", ");
		sb.append("userPw=").append(userPw).append(", ");
		sb.append("userTel=").append(userTel).append(", ");
		sb.append("userEmail=").append(userEmail).append(", ");
		sb.append("nickName=").append(nickName).append(", ");
		sb.append("adminChk=").append(adminChk);
		sb.append("]");
		return sb.toString();
	}






    
    

}