package Controller;

import java.sql.SQLException;
import java.util.List;

import DAO.DoacaoDAO;
import DAO.EstoqueDAO;
import Model.Doacao;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;

/** O endereço vazio é a raiz do sistema. */
@WebServlet("")
public class InicioControle extends Controle {

    private static final int ULTIMAS = 5;

    private final EstoqueDAO estoqueDAO = new EstoqueDAO();
    private final DoacaoDAO doacaoDAO = new DoacaoDAO();

    @Override
    protected String mostrar(HttpServletRequest request) throws SQLException {
        List<Doacao> doacoes = doacaoDAO.consultarTodos();
        request.setAttribute("doacoes", doacoes.subList(0, Math.min(ULTIMAS, doacoes.size())));
        request.setAttribute("estoques", estoqueDAO.consultarTodos());
        return "inicio";
    }
}
