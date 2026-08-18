package com.cms.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String DEFAULT_URL = "jdbc:mysql://localhost:3306/complaint_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    private static final String DEFAULT_USER = "root";
    private static final String DEFAULT_PASSWORD = "";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    private DBConnection() {
    }

    public static Connection getConnection() throws SQLException {
        String url = firstNonBlank(System.getenv("CMS_DB_URL"), System.getProperty("cms.db.url"), DEFAULT_URL);
        String user = firstNonBlank(System.getenv("CMS_DB_USER"), System.getProperty("cms.db.user"), DEFAULT_USER);
        String password = firstNonBlank(System.getenv("CMS_DB_PASSWORD"), System.getProperty("cms.db.password"), DEFAULT_PASSWORD);
        return DriverManager.getConnection(url, user, password);
    }

    private static String firstNonBlank(String first, String second, String fallback) {
        if (first != null && !first.trim().isEmpty()) {
            return first;
        }
        if (second != null && !second.trim().isEmpty()) {
            return second;
        }
        return fallback;
    }
}
