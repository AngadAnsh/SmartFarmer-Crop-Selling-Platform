package smartFarmer;

import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegisterFarmerServlet")
public class RegisterFarmerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String mobile = request.getParameter("mobile");
        String village = request.getParameter("village");
        String password = request.getParameter("password");

        String farmersDir =
                getServletContext().getRealPath("/") + "farmers";

        File dir = new File(farmersDir);

        if (!dir.exists()) {
            dir.mkdirs();
        }

        File file = new File(dir, "farmers.txt");

        try (PrintWriter pw =
                new PrintWriter(new FileWriter(file, true))) {

            pw.println(
                name + "|" +
                mobile + "|" +
                village + "|" +
                password
            );
        }

        response.sendRedirect(
                "farmer-login.jsp?success=Registration Successful");
    }
}