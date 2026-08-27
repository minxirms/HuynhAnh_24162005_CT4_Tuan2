package minxi.vn.repository;

import java.sql.Connection;
import java.sql.DriverManager;

public class JDBCConnect {

	private final String serverName = "localhost";
	private final String dbName = "xinchao";
	private final String portNumber = "1433";
	private final String instance = "";
	private final String userID = "sa";
	private final String password = "123";

	public Connection getConnection() throws Exception {
		String url = "jdbc:sqlserver://" + serverName + ":" + portNumber + (instance.isEmpty() ? "" : "\\" + instance)
				+ ";databaseName=" + dbName;

		Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

		return DriverManager.getConnection(url, userID, password);
	}

}
