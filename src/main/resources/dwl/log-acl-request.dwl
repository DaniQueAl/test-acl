%dw 2.0
output application/json indent=true
---
// LOG REQUEST al API Gateway ACL (dwl/log-acl-request.dwl).
// Token enmascarado; nunca se loguea el client_secret.
var tokenMask = if (isEmpty(vars.accessToken default "")) "(sin token)" else (vars.accessToken[0 to 19] ++ "...(oculto)")
---
{
	paso: "2. REQUEST al API Gateway ACL",
	operacion: vars.operation default "",
	correlationId: correlationId,
	timestamp: now(),
	metodo: vars.aclMethod,
	url: "https://" ++ p('apigw.host') ++ p('apigw.basePath') ++ vars.aclPath,
	headers: {
		Authorization: "Bearer " ++ tokenMask,
		Accept: "application/json",
		("X-Mock-Status": vars.mockStatus) if (!isEmpty(vars.mockStatus default ""))
	},
	queryParams: vars.aclQueryParams
}
