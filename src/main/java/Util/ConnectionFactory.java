package Util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/** Endereço, usuário e senha vêm de variáveis de ambiente: a senha nunca fica no código. */
public class ConnectionFactory {

    private static final String URL =
            System.getenv().getOrDefault("HEMOCENTRO_DB_URL", "jdbc:mysql://localhost:3306/hemocentro_chaps");
    private static final String USUARIO = System.getenv().getOrDefault("HEMOCENTRO_DB_USUARIO", "root");
    private static final String SENHA = System.getenv().getOrDefault("HEMOCENTRO_DB_SENHA", "");

    static {
        // Dentro de um servidor web, o DriverManager não acha sozinho o driver que está no WEB-INF/lib.
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USUARIO, SENHA);
    }
}
