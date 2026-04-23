package scoremanager.main;

import bean.Student;
import bean.Teacher;
import dao.StudentDao;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import tool.Action;

public class StudentUpdateExecuteAction extends Action {

    @Override
    public void execute(HttpServletRequest req, HttpServletResponse res) throws Exception {		
		HttpSession session = req.getSession();
		Teacher teacher = (Teacher) session.getAttribute("user");
		
		int ent_year = Integer.parseInt(req.getParameter("ent_year"));
		String student_no = req.getParameter("no");
		String student_name = req.getParameter("name");
		String class_num = req.getParameter("class_num");
		boolean isAttend = req.getParameter("is_attend") != null;
		
		Student student = new Student();
		StudentDao studentDao = new StudentDao();
		
		student.setStudentNo(student_no);
		student.setStudentName(student_name);
		student.setEntYear(ent_year);
		student.setClassNum(class_num);
		student.setAttend(isAttend);
		student.setSchool(teacher.getSchool());
		
		studentDao.save(student);
		
		req.getRequestDispatcher("student_update_done.jsp").forward(req, res);
    }
}