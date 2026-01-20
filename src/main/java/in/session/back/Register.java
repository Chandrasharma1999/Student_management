package in.session.back;

import java.io.IOException;
import java.io.PrintWriter;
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

@WebServlet("/register")
public class Register extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest reg, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String Name = reg.getParameter("Name");
		String Gmail = reg.getParameter("Gmail");
		String Password = reg.getParameter("Password");
		String Phone_number = reg.getParameter("Phone number");
		String Gender = reg.getParameter("Gender");
		String Lang[] = reg.getParameterValues("Language");
		String Select_lang = " ";
		if (Lang != null) {
			for (int i = 0; i < Lang.length; i++) {
				Select_lang = Select_lang + Lang[i] + ",";
			}
		}
		String Education = reg.getParameter("Higher_Education");
		String Comment = reg.getParameter("Comment");
		PrintWriter out = resp.getWriter();
		HttpSession session = reg.getSession();

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/reg_details", "root", "4240");
			PreparedStatement ps = con.prepareStatement(
					"insert into reg_user(Name,Gmail_id,Password,Phone_no,Gender,Preffered_language,Education,Comment) values(?,?,?,?,?,?,?,?)");
			ps.setString(1, Name);
			ps.setString(2, Gmail);
			ps.setString(3, Password);
			ps.setString(4, Phone_number);
			ps.setString(5, Gender);
			ps.setString(6, Select_lang);
			ps.setString(7, Education);
			ps.setString(8, Comment);

			int count = ps.executeUpdate();

			if (count > 0) {
				resp.setContentType("text/html");
				//out.print("<h3 style='color: green'>User registerd successfully</h3>");
				session.setAttribute("massege", "User registered successfully");
				RequestDispatcher rd = reg.getRequestDispatcher("/RegisterForm.jsp");
				rd.include(reg, resp);

			} else {
				resp.setContentType("text/html");
				session.setAttribute("massege", "User did't register successfully");
				RequestDispatcher rd = reg.getRequestDispatcher("/RegisterForm.jsp");
				rd.include(reg, resp);
			}
		} catch (Exception e) {

			resp.setContentType("text/html");
			session.setAttribute("massege", "Exception occured--: "+e.getMessage());
			RequestDispatcher rd = reg.getRequestDispatcher("/RegisterForm.jsp");
			rd.include(reg, resp);
		}

	}

}
