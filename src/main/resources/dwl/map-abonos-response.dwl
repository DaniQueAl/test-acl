%dw 2.0
output application/json skipNullOn="everywhere"
---
// Consolidacion abonos (scatter-gather):
// - vars.payoutsPayload: ACL GET /{documentNumber}/payouts (completo) -> abonosPorDia
// - vars.totalsPayload:  ACL GET /{documentNumber}/payouts/totals (paginado) -> abonosPorComercio + _pagination
var payoutsItems = vars.payoutsPayload.items default vars.payoutsPayload.data default []
var totalsItems = vars.totalsPayload.items default vars.totalsPayload.data default []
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
		abonosPorDia: payoutsItems map (item) -> {
			fecha: item.date default item.fecha,
			montoAbono: item.payoutAmount default item.montoAbono,
			comisionAbono: item.payoutFee default item.comisionAbono,
			ivaAbono: item.payoutTax default item.ivaAbono,
			montoAnulacion: item.reversalAmount default item.montoAnulacion,
			comisionAnulacion: item.reversalFee default item.comisionAnulacion,
			ivaAnulacion: item.reversalTax default item.ivaAnulacion,
			montoCobro: item.chargeAmount default item.montoCobro,
			ivaCobro: item.chargeTax default item.ivaCobro,
			totalAbono: item.totalPayout default item.totalAbono
		},
		abonosPorComercio: totalsItems map (item) -> {
			codigoComercio: item.merchantId default item.codigoComercio,
			nombreFantasia: item.merchantName default item.nombreFantasia,
			totalAbonos: item.totalPayouts default item.totalAbonos
		}
	},
	_pagination: {
		page: (attributes.queryParams.page default 1) as Number,
		size: (attributes.queryParams.size default 20) as Number,
		length: sizeOf(totalsItems)
	}
}
