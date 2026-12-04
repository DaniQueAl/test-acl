%dw 2.0
output application/json skipNullOn="everywhere"
---
// ACL GET /{documentNumber}/withholdings -> modelo canonico Transbank {meta, data.retenciones[], _pagination}
var items = payload.items default payload.data default []
---
{
	meta: {
		_clienteId: vars.clienteId,
		_msgId: correlationId,
		_rqDateTime: now() as String {format: "yyyy-MM-dd'T'HH:mm:ss"},
		_transactionId: uuid(),
		_version: p('api.version')
	},
	data: {
		retenciones: items map (item) -> {
			fechaRetencion: item.date default item.fechaRetencion,
			motivoRetencion: item.reason default item.motivoRetencion,
			montoRetencion: item.amount default item.montoRetencion
		}
	},
	_pagination: {
		page: (attributes.queryParams.page default 1) as Number,
		size: (attributes.queryParams.size default 20) as Number,
		length: sizeOf(items)
	}
}
