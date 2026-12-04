%dw 2.0
output application/json indent=true
---
// LOG ENTRADA a la API canonica.
// Enmascara RUT (clienteId) y cuenta corriente; nunca loguea authorization.
fun maskRut(rut) = if (isEmpty(rut default "")) ""
	else (if (sizeOf(rut) > 4) (rut[0 to 3] ++ "***" ++ rut[-1 to -1]) else "***")
fun maskCuenta(cuenta) = if (isEmpty(cuenta default "")) ""
	else (if (sizeOf(cuenta) > 4) (cuenta[0 to 3] ++ "***" ++ cuenta[-1 to -1]) else "***")
---
{
	paso: "1. ENTRADA a la API canonica",
	operacion: vars.operation,
	correlationId: correlationId,
	timestamp: now(),
	metodo: attributes.method,
	requestUri: attributes.requestUri,
	clienteId: maskRut(vars.clienteId default ''),
	clienteIdEnmascarado: true,
	queryParams: attributes.queryParams
		- "cuenta-corriente"
		+ ("cuenta-corriente": maskCuenta(attributes.queryParams['cuenta-corriente'] default "")) if (attributes.queryParams['cuenta-corriente']?),
	xMockStatus: attributes.headers['x-mock-status'],
	headers: attributes.headers - "authorization" - "client_secret"
}
