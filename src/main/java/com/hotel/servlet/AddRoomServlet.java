package com.hotel.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class AddRoomServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int roomId = Integer.parseInt(request.getParameter("room_id"));
        String roomType = request.getParameter("room_type");
        int price = Integer.parseInt(request.getParameter("price"));
        String status = request.getParameter("status");

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");

            Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@//192.168.0.191:1521/XE",
                "C##HOTEL",
                "hotel123"
            );

            String sql = "INSERT INTO rooms VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, roomId);
            ps.setString(2, roomType);
            ps.setInt(3, price);
            ps.setString(4, status);

            ps.executeUpdate();

            ps.close();
            con.close();

            // SUCCESS হলে viewRooms.jsp এ redirect
            response.sendRedirect("viewRooms.jsp?msg=Room added successfully");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
