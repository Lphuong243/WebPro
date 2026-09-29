package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import util.MailUtil;

@WebServlet(urlPatterns = {"/emailList"})
public class EmailListServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        if (action == null) {
            action = "join";
        }

        String url = "/index.jsp";

        if (action.equals("join")) {
            url = "/index.jsp";
        } else if (action.equals("add") || request.getParameter("email") != null) {
            String email = request.getParameter("email");
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");

            User.user user = new User.user(firstName, lastName, email);
            request.setAttribute("user", user);

            String message = "";
            try {
                // Gửi email chào mừng bằng JavaMail về email đã điền
                MailUtil.sendWelcomeEmail(email, firstName);
                message = "A confirmation email has been sent to " + email;
            } catch (Exception e) {
                message = "Unable to send email: " + e.getMessage();
                System.err.println(">> [JavaMail Error] Could not send email: " + e.getMessage());
                e.printStackTrace();
            }

            request.setAttribute("message", message);
            url = "/thanks.jsp";
        }

        getServletContext()
                .getRequestDispatcher(url)
                .forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}