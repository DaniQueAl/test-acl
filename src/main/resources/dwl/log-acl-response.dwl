%dw 2.0
output application/json indent=true
---
// LOG RESPONSE del API Gateway ACL (dwl/log-acl-response.dwl).
// Registra x-amzn-RequestId y el status; el body se registra completo
// (el ACL mock no devuelve PII; los datos sensibles de negocio no se loguean a nivel DEBUG).
{
	paso: "3. RESPONSE del API Gateway ACL",
	operacion: vars.operation default "",
	correlationId: correlationId,
	timestamp: now(),
	statusCode: attributes.statusCode,
	reasonPhrase: attributes.reasonPhrase,
	xAmznRequestId: attributes.headers['x-amzn-requestid'],
	headers: attributes.headers - "authorization"
}
