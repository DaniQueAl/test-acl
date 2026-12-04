%dw 2.0
output application/json skipNullOn="everywhere"
---
// ACL GET /{documentNumber}/debts -> modelo canonico Transbank {meta, data.deudas[], _pagination}
// El ACL devuelve items con campos equivalentes; se mapean al contrato canonico.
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
		deudas: items map (item) -> {
			tipoDeuda: item.debtType default item.tipoDeuda,
			numeroOperacion: item.operationNumber default item.numeroOperacion,
			montoMoraPesos: item.arrearsAmountClp default item.montoMoraPesos,
			montoMoraDolar: item.arrearsAmountUsd default item.montoMoraDolar,
			diasMora: item.arrearsDays default item.diasMora,
			fechaVencimiento: item.dueDate default item.fechaVencimiento,
			tramoDeuda: item.arrearsRange default item.tramoDeuda,
			(idRetencion: item.withholdingId) if (item.withholdingId != null),
			(retencion: item.withholding) if (item.withholding != null),
			codigoProducto: item.productCode default item.codigoProducto,
			idComercio: item.merchantId default item.idComercio
		}
	},
	_pagination: {
		page: (attributes.queryParams.page default 1) as Number,
		size: (attributes.queryParams.size default 20) as Number,
		length: sizeOf(items)
	}
}
