package usermanagement.example;

import java.util.List;

public class Registration extends ExampleSupport{
	
	
	public String register() {
		if (isInvalid(getName())) return INPUT;
        if (isInvalid(getEmail())) return INPUT;
        if (isInvalid(String.valueOf(getMobile()))) return INPUT;
        
       
		LoginDAO dao = new LoginDAO();
        if (dao.saveUser(getName(), getMobile(),getEmail(),getUsername(),getPassword())) {
            return SUCCESS;
        } else {
            return "FAILED";
        }
	}
	
	  private boolean isInvalid(String value) {
	        return (value == null || value.length() == 0);
	    }
	  
	private String name;
	private Long mobile;
	private String email;
	private String username;
	private String password;
	
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	
	public Long getMobile() {
		return mobile;
	}
	public void setMobile(Long mobile) {
		this.mobile = mobile;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}

	

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}
	
	
	  

}
