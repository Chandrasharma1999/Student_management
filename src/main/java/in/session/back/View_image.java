package in.session.back;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.mysql.cj.Session;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
@WebServlet("/Update_image")
@MultipartConfig
public class View_image extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest reg, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		int User_id = Integer.parseInt(reg.getParameter("User_id"));
		Part image = reg.getPart("Image");
		
		HttpSession session = reg.getSession();
		resp.setContentType("text/html");
		InputStream Input_image=null;
		if(image!=null) { 
		Input_image = image.getInputStream();
		}
		try { 

			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/reg_details","root","4240");
			PreparedStatement ps = con.prepareStatement("update reg_user set image=? where id=?");
			
			ps.setBinaryStream(1, Input_image,image.getSize());
			ps.setInt(2, User_id);
			
			int count = ps.executeUpdate();	
		if(count>0) {
			 
			session.setAttribute("inf", "Image uploaded successfully");
			
		}
		else {	
		
		session.setAttribute("info", "Image did't upload !");
		RequestDispatcher rd = reg.getRequestDispatcher("/Profile.jsp");
		rd.include(reg, resp);
		}
		
	}	
		catch (Exception e) {
			
			session.setAttribute("info", "Exception Occured-:"+e.getMessage());
			RequestDispatcher rd = reg.getRequestDispatcher("/Profile.jsp");
			rd.include(reg, resp);
		  }
		
		}	
	}

