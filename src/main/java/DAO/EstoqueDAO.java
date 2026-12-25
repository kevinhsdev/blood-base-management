package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import Model.Estoque;
import Util.ConnectionFactory;

/** Só lê: quem escreve na tabela ESTOQUE são as triggers (database/hemocentro.sql). */
public class EstoqueDAO {

    private static final String CONSULTA = "select * from ESTOQUE "
            + "order by field(tipo_sanguineo, 'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-')";

    public List<Estoque> consultarTodos() throws SQLException {
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement comando = con.prepareStatement(CONSULTA);
             ResultSet rs = comando.executeQuery()) {
            List<Estoque> lista = new ArrayList<>();
            while (rs.next()) {
                Estoque estoque = new Estoque();
                estoque.setTipoSanguineo(rs.getString("tipo_sanguineo"));
                estoque.setQuantidadeSangue(rs.getDouble("qtd_sangue"));
                lista.add(estoque);
            }
            return lista;
        }
    }
}
