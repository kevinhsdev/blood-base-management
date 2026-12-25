<%@ tag pageEncoding="UTF-8" body-content="scriptless" description="Item do menu; o corpo é o desenho do ícone" %>
<%@ attribute name="href" required="true" %>
<%@ attribute name="nome" required="true" %>
<%@ attribute name="atual" type="java.lang.Boolean" required="true" %>
<a href="${href}" ${atual ? 'aria-current="page"' : ''}><svg viewBox="0 0 24 24" aria-hidden="true"><jsp:doBody /></svg><span>${nome}</span></a>
