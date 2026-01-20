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

@WebServlet("/update")
public class Modify  extends HttpServlet {
	
@Override
protected void doPost(HttpServletRequest reg, HttpServletResponse resp) throws ServletException, IOException {
	// TODO Auto-generated method stub
	String User_id = reg.getParameter("User_id");
	String Name = reg.getParameter("Name");
	String Gmail = reg.getParameter("Gmail");
	String Phone_number = reg.getParameter("Phone number");
	String Gender = reg.getParameter("Gender");
	String Lang[] = reg.getParameterValues("Language");
	String Select_lang = " ";
	if (Lang != null) {
		for (int i = 0; i < Lang.length; i++) {
			Select_lang = Select_lang + Lang[i] + ",";
		}
	}
	HttpSession session = reg.getSession();
	String Education = reg.getParameter("Higher_Education");
	
     	try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/reg_details", "root", "4240");
		PreparedStatement ps = con.prepareStatement(
				"update reg_user set Name=?,Gmail_id=?,Phone_no=?,Gender=?,Preffered_language=?,Education=? where id=?");
		ps.setString(1, Name);
		ps.setString(2, Gmail);
		ps.setString(3, Phone_number);
		ps.setString(4, Gender);
		ps.setString(5, Select_lang);
		ps.setString(6, Education);
		ps.setString(7, User_id);

		int count = ps.executeUpdate();
  
		if (count > 0) {
			
			session.setAttribute("Name", Name);
			session.setAttribute("Phone_no", Phone_number);
			session.setAttribute("Gmail_id", Gmail);
			session.setAttribute("Gender", Gender);
			session.setAttribute("Language", Select_lang);
			session.setAttribute("Education", Education);
			
			resp.setContentType("text/html");
			session.setAttribute("sms", "User registered successfully");
			RequestDispatcher rd = reg.getRequestDispatcher("/Modify.jsp");
			rd.include(reg, resp);

		} else {
			resp.setContentType("text/html");
			session.setAttribute("sms", "User did't updated successfully");
			RequestDispatcher rd = reg.getRequestDispatcher("/Modify.jsp");
			rd.include(reg, resp);
		}
	} catch (Exception e) {

		resp.setContentType("text/html");
		session.setAttribute("sms", "Exception occured--: "+e.getMessage());
		RequestDispatcher rd = reg.getRequestDispatcher("/Modify.jsp");
		rd.include(reg, resp);
	}

  }

}
