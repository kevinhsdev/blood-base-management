<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<fmt:setLocale value="pt_BR" />
<c:set var="raiz" value="${pageContext.request.contextPath}" />
<t:pagina titulo="Compatibilidade" ativo="compatibilidade">
  <header class="titulo">
    <h1>Quem pode doar?</h1>
  </header>

  <section class="painel">
    <h2>Tipo sanguíneo do paciente</h2>
    <nav class="tipos tipos-grandes" aria-label="Tipo sanguíneo do paciente">
      <c:forEach var="t" items="${tipos}">
        <c:url var="link" value="/compatibilidade"><c:param name="tipo" value="${t}" /></c:url>
        <a href="${link}" ${t == tipoPaciente ? 'aria-current="true"' : ''}>${t}</a>
      </c:forEach>
    </nav>
    <c:if test="${not empty tipoPaciente}">
      <p class="recebe">Paciente <strong>${tipoPaciente}</strong> recebe de
        <c:forEach var="t" items="${tiposCompativeis}"><b class="tipo">${t}</b> </c:forEach>
      </p>
    </c:if>
  </section>

  <c:if test="${not empty tipoPaciente}">
    <section class="painel" id="tabelaCompativeis">
      <h2>Doadores compatíveis</h2>
      <c:choose>
        <c:when test="${empty doadores}"><p class="vazio">Nenhum doador cadastrado pode doar para ${tipoPaciente}.</p></c:when>
        <c:otherwise>
          <table>
            <thead><tr><th>Nome</th><th>Tipo</th><th>Telefone</th><th class="extra numero">Peso</th></tr></thead>
            <tbody>
              <c:forEach var="d" items="${doadores}">
                <tr>
                  <td><c:out value="${d.nome}" /></td>
                  <td><b class="tipo">${d.tipoSanguineo}</b></td>
                  <td class="junto"><c:out value="${d.telefone}" /></td>
                  <td class="extra numero"><fmt:formatNumber value="${d.peso}" maxFractionDigits="1" /> kg</td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </c:otherwise>
      </c:choose>
    </section>
  </c:if>
</t:pagina>
