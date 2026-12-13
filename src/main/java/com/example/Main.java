
package com.example;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class Main {

    public static void main(String[] args) throws SQLException {
        System.out.println("It works!");
//        String url = "jdbc:postgresql://localhost:5432/dev01";
        Properties props = new Properties();

        String url = System.getProperty("url");
        String user = System.getProperty("user");
        String pass = System.getProperty("password");
        String ssl = System.getProperty("ssl");

        props.setProperty("user", user);
        props.setProperty("password", pass);
        props.setProperty("ssl", ssl);

        String dbName = "postgres";

        if (null != System.getProperty("PGDBNAME")) {
            dbName = System.getProperty("PGDBNAME");
        }
        props.setProperty("PGDBNAME", dbName);

        String protocolVersion = "3.2";

        if (null != System.getProperty("protocolVersion")) {
            protocolVersion = System.getProperty("protocolVersion");
        }
        props.setProperty("protocolVersion", protocolVersion);

        Connection conn = DriverManager.getConnection(url, props);
    }
}