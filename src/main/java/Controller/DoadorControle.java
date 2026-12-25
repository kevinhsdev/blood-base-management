package Controller;

import java.sql.SQLException;

import DAO.DoadorDAO;
import Model.Doador;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;

@WebServlet("/doadores")
public class DoadorControle extends Controle {

    private static final String INEXISTENTE = "Não existe doador com esse ID.";

    private final DoadorDAO dao = new DoadorDAO();

    @Override
    protected String mostrar(HttpServletRequest request) throws SQLException {
        Integer id = idBuscado(request);
        if (id != null) {
            Doador doador = dao.consultarById(id);
            request.setAttribute("doador", doador);
            if (doador == null) {
                request.setAttribute("aviso", INEXISTENTE);
            }
        }
        request.setAttribute("doadores", dao.consultarTodos().stream()
                .filter(d -> combina(request, d.getIdDoador(), d.getNome())).toList());
        return "doadores";
    }

    @Override
    protected String gravar(HttpServletRequest request) throws SQLException {
        String op = String.valueOf(request.getParameter("op"));
        switch (op) {
            case "Cadastrar":
                dao.cadastrar(ler(request));
                return "Doador cadastrado.";
            case "Atualizar":
                Doador doador = ler(request);
                doador.setIdDoador(inteiro(request, "id", "ID", Integer.MAX_VALUE));
                exigir(dao.atualizar(doador), INEXISTENTE);
                return "Doador atualizado.";
            case "Deletar":
                exigir(dao.deletar(inteiro(request, "id", "ID", Integer.MAX_VALUE)), INEXISTENTE);
                return "Doador excluído.";
            default:
                throw new IllegalArgumentException("Operação desconhecida.");
        }
    }

    private Doador ler(HttpServletRequest request) {
        Doador doador = new Doador();
        doador.setNome(texto(request, "nome", "Nome", 100));
        doador.setIdade(inteiro(request, "idade", "Idade", 120));
        doador.setTelefone(texto(request, "telefone", "Telefone", 20));
        doador.setTipoSanguineo(tipo(request));
        doador.setPeso(numero(request, "peso", "Peso", 500));
        return doador;
    }
}
