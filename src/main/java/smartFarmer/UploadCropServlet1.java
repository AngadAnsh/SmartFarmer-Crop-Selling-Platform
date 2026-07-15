package smartFarmer;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet("/uploadCrop1")
@MultipartConfig(maxFileSize = 16177215)
public class UploadCropServlet1 extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

        	HttpSession session = request.getSession();

            String cropName = request.getParameter("cropName");
            String price = request.getParameter("price");
            String quantity = request.getParameter("quantity");
            String contactNo = request.getParameter("contactNo");
            String description = request.getParameter("description");

            Part filePart = request.getPart("image");

            String fileName =
                    System.currentTimeMillis() + "_"
                    + filePart.getSubmittedFileName();

            String uploadPath =
                    getServletContext().getRealPath("/")
                    + "marketplace"
                    + File.separator;

            File dir = new File(uploadPath);

            if (!dir.exists()) {
                dir.mkdirs();
            }

            filePart.write(uploadPath + fileName);

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
            	    "INSERT INTO crops(crop_name,price,quantity,contact_no,description,image) " +
            	    "VALUES(?,?,?,?,?,?)"
            	);

            ps.setString(1, cropName);
            ps.setDouble(2, Double.parseDouble(price));
            ps.setInt(3, Integer.parseInt(quantity));
            ps.setString(4, contactNo);
            ps.setString(5, description);
            ps.setString(6, fileName);

            int result = ps.executeUpdate();
            System.out.println("Insert Result = " + result);
            System.out.println("Crop Name = " + cropName);
            System.out.println("Price = " + price);
            System.out.println("Quantity = " + quantity);
            System.out.println("Contact = " + contactNo);
            System.out.println("Description = " + description);
            System.out.println("File = " + fileName);

            ps.close();
            con.close();

            if(result > 0){
            	response.sendRedirect("crops.jsp");
            } else {
            	response.sendRedirect(
            	        "upload-crop.jsp?error=Upload Failed");
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "upload-crop.jsp?error=" + e.getMessage());
        }
    }
}