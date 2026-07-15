package smartFarmer;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int cropId = Integer.parseInt(request.getParameter("cropId"));

            Connection con = DBConnection.getConnection();

            // Get crop details from crops table
            PreparedStatement cropPs = con.prepareStatement(
                "SELECT crop_name, price FROM crops WHERE id=?"
            );

            cropPs.setInt(1, cropId);

            ResultSet rs = cropPs.executeQuery();

            String cropName = "";
            double totalPrice = 0;

            if (rs.next()) {
                cropName = rs.getString("crop_name");
                totalPrice = rs.getDouble("price");
            }

            // Insert order with price
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO orders(crop_id, crop_name, buyer_name, quantity, total_price) VALUES(?,?,?,?,?)"
            );

            ps.setInt(1, cropId);
            ps.setString(2, cropName);
            ps.setString(3, "Buyer");
            ps.setInt(4, 1);
            ps.setDouble(5, totalPrice);

            int result = ps.executeUpdate();

            System.out.println("Order Inserted = " + result);
            System.out.println("Crop ID = " + cropId);
            System.out.println("Crop Name = " + cropName);
            System.out.println("Price = " + totalPrice);

            rs.close();
            cropPs.close();
            ps.close();
            con.close();

            response.sendRedirect("buyer-orders.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("marketplace.jsp?error=" + e.getMessage());
        }
    }
}