/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mindmaze.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL = envOrDefault("MINDMAZE_DB_URL", "jdbc:mysql://localhost:3306/mindmaze");
    private static final String USER = envOrDefault("MINDMAZE_DB_USER", "janbi");
    private static final String PASSWORD = System.getenv("MINDMAZE_DB_PASSWORD");

    private static String envOrDefault(String key, String fallback) {
        String val = System.getenv(key);
        return (val != null && !val.trim().isEmpty()) ? val : fallback;
    }

    /**
     * Opens and returns a fresh JDBC Connection per caller so try-with-resources does not
     * close a connection shared by concurrent requests.
     */
    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException e) {
            System.err.println("MySQL JDBC Driver not found.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("Database connection failed.");
            e.printStackTrace();
        }
        return null;
    }

    /** Kept for backward compatibility; callers should close their own Connection via try-with-resources. */
    public static void closeConnection() {
    }

    public static void main(String[] args) {
        try (Connection con = getConnection()) {
            System.out.println(con != null ? "Database connected successfully!" : "Database connection failed!");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
