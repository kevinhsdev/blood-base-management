package Controller;

import java.sql.SQLException;
import java.util.List;

import DAO.EstoqueDAO;
import Model.Estoque;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;

@WebServlet("/estoque")
public class EstoqueControle extends Controle {

    private final EstoqueDAO dao = new EstoqueDAO();

    @Override
    protected String mostrar(HttpServletRequest request) throws SQLException {
        List<Estoque> estoques = dao.consultarTodos();
        request.setAttribute("estoques", estoques);
        request.setAttribute("total", estoques.stream().mapToDouble(Estoque::getQuantidadeSangue).sum());
        return "estoque";
    }
}
