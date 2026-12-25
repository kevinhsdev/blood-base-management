<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<fmt:setLocale value="pt_BR" />
<c:set var="raiz" value="${pageContext.request.contextPath}" />
<t:pagina titulo="Início" ativo="inicio">
  <section class="abertura">
    <div>
      <h1>Bem-vindo ao Hemocentro <em>CHAPS</em></h1>
      <p>Doadores, doações e estoque de sangue em um só lugar.</p>
      <div class="acoes">
        <a class="botao botao-principal" href="${raiz}/doacoes">Registrar doação</a>
        <a class="botao" href="${raiz}/doadores">Cadastrar doador</a>
      </div>
    </div>
    <img src="${raiz}/img/imgNurse.png" alt="" width="998" height="612">
  </section>

  <section class="painel">
    <header class="painel-topo">
      <h2>Estoque agora</h2>
      <a href="${raiz}/estoque">Ver estoque</a>
    </header>
    <t:bolsas estoques="${estoques}" />
  </section>

  <section class="painel">
    <header class="painel-topo">
      <h2>Últimas doações</h2>
      <a href="${raiz}/doacoes">Ver todas</a>
    </header>
    <c:choose>
      <c:when test="${empty doacoes}"><p class="vazio">Nenhuma doação registrada ainda.</p></c:when>
      <c:otherwise>
        <table>
          <thead><tr><th>Doador</th><th>Tipo</th><th>Data</th><th class="numero">Quantidade</th></tr></thead>
          <tbody>
            <c:forEach var="d" items="${doacoes}">
              <fmt:parseDate var="dia" value="${d.data}" pattern="yyyy-MM-dd" />
              <tr>
                <td><c:out value="${d.nome}" /></td>
                <td><b class="tipo">${d.tipoSanguineo}</b></td>
                <td class="junto"><fmt:formatDate value="${dia}" pattern="dd/MM/yyyy" /></td>
                <td class="numero"><fmt:formatNumber value="${d.quantidadeSangue}" maxFractionDigits="1" /> ml</td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </c:otherwise>
    </c:choose>
  </section>
</t:pagina>
