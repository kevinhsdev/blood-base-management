package Controller;

import java.sql.SQLException;
import java.util.List;

import DAO.DoadorDAO;
import Model.Compatibilidade;
import Model.Doador;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;

@WebServlet("/compatibilidade")
public class CompatibilidadeControle extends Controle {

    private final DoadorDAO dao = new DoadorDAO();
    private final Compatibilidade regra = new Compatibilidade();

    @Override
    protected String mostrar(HttpServletRequest request) throws SQLException {
        String tipoPaciente = request.getParameter("tipo");
        if (tipoPaciente != null && TIPOS.contains(tipoPaciente)) {
            List<Doador> compativeis = dao.consultarTodos().stream()
                    .filter(doador -> regra.verificarCompatibilidade(doador, tipoPaciente))
                    .toList();
            request.setAttribute("tipoPaciente", tipoPaciente);
            request.setAttribute("doadores", compativeis);
            request.setAttribute("tiposCompativeis", TIPOS.stream().filter(tipo -> doaPara(tipo, tipoPaciente)).toList());
        }
        return "compatibilidade";
    }

    private boolean doaPara(String tipoDoador, String tipoPaciente) {
        Doador doador = new Doador();
        doador.setTipoSanguineo(tipoDoador);
        return regra.verificarCompatibilidade(doador, tipoPaciente);
    }
}
