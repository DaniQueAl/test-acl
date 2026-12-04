%dw 2.0
output application/java
---
// Query params para ACL GET /{documentNumber}/debts
// - page: base 1 (Transbank) -> base 0 (ACL)
// - sort fijo: dueDate,asc
// - size: se propaga tal cual
{
	sort: "dueDate,asc",
	(page: ((attributes.queryParams.page default 1) as Number - 1)) if (!isEmpty(attributes.queryParams.page default '')),
	(size: attributes.queryParams.size) if (!isEmpty(attributes.queryParams.size default ''))
}
