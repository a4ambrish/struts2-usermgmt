package usermanagement.example;

import java.util.List;

public class UserListAction extends ExampleSupport{

	private List<RegisterEntity> userList;
	  
	  public String userlist() { 
		  LoginDAO dao = new LoginDAO(); 
	  userList = dao.getAllUsers(); return SUCCESS; }
	  
	  public List<RegisterEntity> getUserList() { return userList; }
	 
}
