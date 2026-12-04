%dw 2.0
output application/json skipNullOn="everywhere"
---
// Body unico de error para el error handler global: modelo canonico Transbank {meta, errors[]}.
// Cada bloque del error handler solo define httpStatus/errorCode/errorTitle/errorMessage.
{
	meta: {
		_clienteId: vars.clienteId default null,
		_msgId: correlationId,
		_rqDateTime: now() as String {format: "yyyy-MM-dd'T'HH:mm:ss"},
		_transactionId: uuid(),
		_version: p('api.version')
	},
	errors: [
		{
			status: (vars.httpStatus default 500) as Number,
			code: vars.errorCode default "INTERNAL_SERVER_ERROR",
			title: vars.errorTitle default "Error interno del servidor.",
			detalle: vars.errorMessage default error.description default "Error inesperado."
		}
	]
}
