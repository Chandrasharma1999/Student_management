package in.session.back;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/forgot")
public class ForgetPassword extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest reg, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String Gmail = reg.getParameter("Gmail_id");
		String Phone_no = reg.getParameter("Phone_no");
		String New_password = reg.getParameter("Newpass");
	    String Con_password = reg.getParameter("Conpass");
	    
	    resp.setContentType("text/html");
	              
	    HttpSession session = reg.getSession();
	    
	    if(New_password.equals(null)|| New_password =="" || Con_password.equals(null)|| Con_password==""|| Gmail.equals(null)||Gmail=="" ) {
	    	session.setAttribute("msg", "All feilds are mendatory");
	    	RequestDispatcher rs = reg.getRequestDispatcher("/ForgetPassword.jsp");
	    	rs.include(reg, resp);
	    }
	    else if(!New_password.equals(Con_password)){
	    	session.setAttribute("msg", "Password doesn't match.");
	    	RequestDispatcher rs = reg.getRequestDispatcher("/ForgetPassword.jsp");
	    	rs.include(reg, resp);
	    }
	    else {
	    	
	    	try {
	    	Class.forName("com.mysql.cj.jdbc.Driver");
	    	Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/reg_details", "root", "4240");
	    	PreparedStatement ps = con.prepareStatement(
					"update reg_user set Password=? where Gmail_id=? and Phone_no=?");
	    	
	    	ps.setString(1, New_password);
	    	ps.setString(2, Gmail);
	    	ps.setString(3, Phone_no);
	    	
	    	
	    	int count = ps.executeUpdate();
	    	
	    	if(count > 0) {
	    	 	session.setAttribute("msg", "Password changed successfully");
		    	RequestDispatcher rs = reg.getRequestDispatcher("/ForgetPassword.jsp");
		    	rs.include(reg, resp);	
	    	}
	    	else {
	    		session.setAttribute("msg", "Gmail Id or Phone number is not currect.");
		    	RequestDispatcher rs = reg.getRequestDispatcher("/ForgetPassword.jsp");
		    	rs.include(reg, resp);	
	    	}
	    	
	    	}
	    	catch (Exception e) {
	    		session.setAttribute("msg", "Exception Occured--: "+e.getMessage());
		    	RequestDispatcher rs = reg.getRequestDispatcher("/ForgetPassword.jsp");
		    	rs.include(reg, resp);
			}
	    }
	    
	    
	}

}
