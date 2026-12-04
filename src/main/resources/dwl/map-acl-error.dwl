%dw 2.0
output application/json skipNullOn="everywhere"
---
// Traduce un error 4xx de contrato del ACL (400/403/404/422) al modelo canonico Transbank {meta, errors[]}.
// El ACL devuelve el body del error con errors[] (code/status/title/detail); el canonico usa "detalle".
// NUNCA se reintenta: se traduce tal cual.
---
{
	meta: {
		_clienteId: vars.clienteId,
		_msgId: correlationId,
		_rqDateTime: now() as String {format: "yyyy-MM-dd'T'HH:mm:ss"},
		_transactionId: uuid(),
		_version: p('api.version')
	},
	errors: if (isEmpty(payload.errors default []))
		[{
			status: vars.aclStatus as Number,
			code: "BAD_REQUEST",
			title: "Solicitud invalida.",
			detalle: "El ACL rechazo la solicitud sin detalle."
		}]
	else
		payload.errors map (e) -> {
			status: (e.status default vars.aclStatus) as Number,
			code: e.code default "BAD_REQUEST",
			title: e.title default "Solicitud invalida.",
			detalle: e.detail default e.detalle default "",
			(source: { parameter: e.source.parameter }) if (e.source?.parameter != null)
		}
}
