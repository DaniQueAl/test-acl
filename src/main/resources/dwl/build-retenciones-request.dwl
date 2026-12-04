%dw 2.0
output application/java
---
// Query params para ACL GET /{documentNumber}/withholdings
// - sort fijo: date,desc
// - page: base 1 (Transbank) -> base 0 (ACL)
// - size: se propaga tal cual
{
	sort: "date,desc",
	(page: ((attributes.queryParams.page default 1) as Number - 1)) if (!isEmpty(attributes.queryParams.page default '')),
	(size: attributes.queryParams.size) if (!isEmpty(attributes.queryParams.size default ''))
}
