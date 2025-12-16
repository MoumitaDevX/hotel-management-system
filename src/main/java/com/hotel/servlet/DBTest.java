// This class was used only for DB connection testing

package com.hotel.servlet;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBTest {

    public static void main(String[] args) {

    	String url = "jdbc:oracle:thin:@//192.168.0.191:1521/XE";
        String username = "C##HOTEL";
        String password = "hotel123"; // <-- ekhane system password

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");

            Connection con = DriverManager.getConnection(
                    url, username, password
            );

            if (con != null) {
                System.out.println("✅ DATABASE CONNECTED SUCCESSFULLY");
            }

            con.close();

        } catch (Exception e) {
            System.out.println("❌ DATABASE CONNECTION FAILED");
            e.printStackTrace();
        }
    }
}
