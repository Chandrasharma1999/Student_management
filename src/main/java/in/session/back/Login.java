package in.session.back;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/login")
public class Login extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
	String Gmail = req.getParameter("Gmail");
	String Password = req.getParameter("Password");
	PrintWriter out = resp.getWriter();
	HttpSession session = req.getSession();
	
	try
	{
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/reg_details","root","4240");
		PreparedStatement ps = con.prepareStatement("select * from reg_user where Gmail_id=? and Password=?");
		ps.setString(1, Gmail);
		ps.setString(2, Password);
		
		ResultSet rs =ps.executeQuery();
		if(rs.next()) 
		{
			session.setMaxInactiveInterval(10*60);
			session.setAttribute("Date", LocalDate.now());
			session.setAttribute("User_id", rs.getString("id"));
			session.setAttribute("Name", rs.getString("Name"));
			session.setAttribute("Phone_no", rs.getString("Phone_no"));
			session.setAttribute("Gmail_id", rs.getString("Gmail_id"));
			session.setAttribute("Gender", rs.getString("Gender"));
			session.setAttribute("Language", rs.getString("Preffered_language"));
			session.setAttribute("Education", rs.getString("Education"));
			session.setAttribute("Comment", rs.getString("Comment"));
			
			resp.setContentType("text/html");
			RequestDispatcher sc = req.getRequestDispatcher("/Profile.jsp");
			sc.include(req, resp);	
	
		}
		else
		{
			resp.setContentType("text/html");
			session.setAttribute("msgs", "Gmail ID or Password did't matched.");
			RequestDispatcher sc = req.getRequestDispatcher("/LoginForm.jsp");
			sc.include(req, resp);	
		}	
	}
	catch(Exception e)
	{
		e.printStackTrace();
		resp.setContentType("text/html");
		session.setAttribute("msgs", "Exception Occured--:"+e.getMessage());
		RequestDispatcher sc = req.getRequestDispatcher("/LoginForm.jsp");
		sc.include(req, resp);	
	}
	
  }
	
 }

