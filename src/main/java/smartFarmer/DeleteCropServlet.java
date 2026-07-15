package smartFarmer;

import java.io.*;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteCrop")
public class DeleteCropServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String cropName = request.getParameter("cropName");
            String imageFile = request.getParameter("imageFile");

            if (cropName == null || cropName.trim().isEmpty()) {
                response.sendRedirect(
                        "manage-crops.jsp?error=Invalid crop selection");
                return;
            }

            String marketplacePath =
                    getServletContext().getRealPath("/")
                    + "marketplace" + File.separator;

            String cropsFile =
                    marketplacePath + "crops.txt";

            List<String> remainingCrops =
                    new ArrayList<>();

            File file = new File(cropsFile);

            if (file.exists()) {

                try (BufferedReader reader =
                             new BufferedReader(
                                     new FileReader(file))) {

                    String line;

                    while ((line = reader.readLine()) != null) {

                        String[] parts = line.split("\\|");

                        if (parts.length > 0 &&
                                !parts[0].equalsIgnoreCase(cropName)) {

                            remainingCrops.add(line);
                        }
                    }
                }
            }

            try (BufferedWriter writer =
                         new BufferedWriter(
                                 new FileWriter(file))) {

                for (String crop : remainingCrops) {
                    writer.write(crop);
                    writer.newLine();
                }
            }

            if (imageFile != null &&
                    !imageFile.trim().isEmpty()) {

                File img =
                        new File(marketplacePath + imageFile);

                if (img.exists()) {
                    img.delete();
                }
            }

            response.sendRedirect(
                    "manage-crops.jsp?success=Crop deleted successfully");

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "manage-crops.jsp?error=Error deleting crop");
        }
    }
}