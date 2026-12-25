<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<fmt:setLocale value="pt_BR" />
<c:set var="raiz" value="${pageContext.request.contextPath}" />
<t:pagina titulo="Banco de dados fora do ar" ativo="">
  <section class="painel falha" role="alert">
    <h1>Não consegui falar com o banco de dados</h1>
    <p>Confira estes três pontos e tente de novo:</p>
    <ul>
      <li>o MySQL está ligado;</li>
      <li>o script <code>database/hemocentro.sql</code> já foi executado;</li>
      <li>a senha está na variável <code>HEMOCENTRO_DB_SENHA</code>.</li>
    </ul>
    <a class="botao botao-principal" href="">Tentar de novo</a>
  </section>
</t:pagina>
