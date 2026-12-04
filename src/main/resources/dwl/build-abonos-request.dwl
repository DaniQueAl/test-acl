%dw 2.0
output application/java
---
// Filtros de abonos: contrato canonico Transbank -> contrato ACL
// fecha-inicio -> startDate | fecha-fin -> endDate
// cuenta-corriente -> accounts | medio-pago -> paymentMethods (CREDITO/DEBITO/PREPAGO -> C/D/P)
var medioPagoMapa = {
	"CREDITO": "C",
	"DEBITO": "D",
	"PREPAGO": "P"
}
---
{
	startDate: attributes.queryParams['fecha-inicio'],
	endDate: attributes.queryParams['fecha-fin'],
	accounts: attributes.queryParams['cuenta-corriente'],
	paymentMethods: medioPagoMapa[attributes.queryParams['medio-pago'] default '']
}
