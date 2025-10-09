package usermanagement.example;

import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;

import javax.sql.DataSource;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

public class LoginDAO {
    private static SessionFactory sessionFactory;
    private static DataSource dataSource;

    static {
        Properties props = new Properties();
        try (InputStream input = LoginDAO.class.getClassLoader().getResourceAsStream("db.properties")) {
            if (input == null) {
                throw new RuntimeException("db.properties not found");
            }
            props.load(input);
        } catch (IOException e) {
            throw new RuntimeException("Failed to load db.properties", e);
        }
		
		  //\ HikariCP configuration 
          HikariConfig config = new HikariConfig();
		  config.setJdbcUrl(props.getProperty("db.url"));
		  config.setUsername(props.getProperty("db.username"));
		  config.setPassword(props.getProperty("db.password"));
		  config.setDriverClassName(props.getProperty("db.driver"));
		  config.setMaximumPoolSize(Integer.parseInt(props.getProperty("db.poolsize",
		  "10"))); dataSource = new HikariDataSource(config);
		 
    // Hibernate configuration (direct JDBC, not JNDI)
    Configuration hibernateConfig = new Configuration();
    hibernateConfig.addAnnotatedClass(LoginEntity.class);
    hibernateConfig.setProperty("hibernate.dialect", "org.hibernate.dialect.H2Dialect");
    hibernateConfig.setProperty("hibernate.hbm2ddl.auto", "update");
    hibernateConfig.setProperty("hibernate.hikari.maximumPoolSize", String.valueOf(10));
    hibernateConfig.setProperty("hibernate.connection.driver_class", props.getProperty("db.driver"));
    hibernateConfig.setProperty("hibernate.connection.url", props.getProperty("db.url"));
    hibernateConfig.setProperty("hibernate.connection.username", props.getProperty("db.username"));
    hibernateConfig.setProperty("hibernate.connection.password", props.getProperty("db.password"));
    
    hibernateConfig.setProperty("hibernate.show_sql", "true");
    hibernateConfig.setProperty("hibernate.format_sql", "true");
    hibernateConfig.addAnnotatedClass(RegisterEntity.class);
    sessionFactory = hibernateConfig.buildSessionFactory();

        // Create table and insert sample data for H2
		
		  try (java.sql.Connection conn = dataSource.getConnection();
		  java.sql.Statement stmt = conn.createStatement()) { stmt.
		  executeUpdate("CREATE TABLE IF NOT EXISTS users (id BIGINT PRIMARY KEY,name VARCHAR(255)  NOT NULL,mobile bigint  NOT NULL,email VARCHAR(255)  NOT NULL ,username VARCHAR(255) UNIQUE NOT NULL, password VARCHAR(255) NOT NULL)"); 
		  //stmt.executeUpdate("MERGE INTO login (id,username, password) KEY(username) VALUES (1,'admin', 'admin')"); 
		  } 
		  
		  catch (Exception e) { 
			  throw new  RuntimeException("Failed to create table or insert sample data in H2", e); }
		 
        
        
    }

    public boolean validateUser(String username, String password) {
        try (Session session = sessionFactory.openSession()) {
            RegisterEntity user = session.createQuery(
                "FROM RegisterEntity  WHERE username = :username AND password = :password", RegisterEntity.class)
                .setParameter("username", username)
                .setParameter("password", password)
                .uniqueResult();
            return user != null;
        }
    }

	public boolean saveUser(String name, Long mobile, String email, String userName, String password) {
		
		RegisterEntity userRegister=new RegisterEntity();
		userRegister.setName(name);
	    userRegister.setMobile(mobile);
	    userRegister.setEmail(email);
	    userRegister.setUsername(userName);
	    userRegister.setPassword(password);

	    Transaction transaction = null;

	    try (Session session = sessionFactory.openSession()) {
	    	
	    	
	    	transaction= session.beginTransaction();
	        session.save(userRegister);
	        transaction.commit();
	        System.out.println();
	        return true;

	    } catch (Exception e) {
	        
	        e.printStackTrace();
	        return false;
	    }
		
	}
	//userRegister
	
	  public List<RegisterEntity> getAllUsers() { try (Session session =
	  sessionFactory.openSession()) { return session.createQuery("FROM RegisterEntity",
	  RegisterEntity.class).list(); } catch (Exception e) { e.printStackTrace();
	  return new ArrayList<>(); } }
	 


}


//kumar.manjeet@nic.in