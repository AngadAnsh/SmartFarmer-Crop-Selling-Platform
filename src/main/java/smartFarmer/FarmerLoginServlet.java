package smartFarmer;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/farmerLoginServlet")
public class FarmerLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String mobile = request.getParameter("mobile");
        String password = request.getParameter("password");

        String farmersFile = getServletContext().getRealPath("/")
                + "farmers" + File.separator + "farmers.txt";

        boolean loginSuccess = false;
        String farmerName = "";

        File file = new File(farmersFile);

        if (file.exists()) {

            try (BufferedReader br =
                    new BufferedReader(new FileReader(file))) {

                String line;

                while ((line = br.readLine()) != null) {

                    String[] parts = line.split("\\|");

                    if (parts.length >= 4
                            && parts[1].equals(mobile)
                            && parts[3].equals(password)) {

                        loginSuccess = true;
                        farmerName = parts[0];
                        break;
                    }
                }
            }
        }

        if (loginSuccess) {

        	HttpSession session = request.getSession();

        	session.setAttribute("farmerName", farmerName);

        	response.sendRedirect("index.jsp");

        } else {

            response.sendRedirect(
                    "farmer-login.jsp?error=Invalid Mobile or Password");
        }
    }
}