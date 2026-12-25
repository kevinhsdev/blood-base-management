<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<fmt:setLocale value="pt_BR" />
<c:set var="raiz" value="${pageContext.request.contextPath}" />
<t:pagina titulo="Estoque" ativo="estoque">
  <header class="titulo">
    <h1>Estoque</h1>
    <p><strong><fmt:formatNumber value="${total}" maxFractionDigits="1" /> ml</strong> disponíveis</p>
  </header>

  <section class="painel estoque" aria-label="Estoque por tipo sanguíneo">
    <t:bolsas estoques="${estoques}" />
    <p class="dica">O nível de cada bolsa é comparado com o tipo que tem mais sangue.</p>
  </section>
</t:pagina>
