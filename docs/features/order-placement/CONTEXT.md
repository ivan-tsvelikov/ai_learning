---
status: Living
updated_at: 2026-12-29
---

# Domain Context — order-placement

<!--
CONTEXT.md is the domain glossary — not a PRD and not a scratch pad. NO implementation
detail here (no datastore/broker/framework names, no API contracts) — only domain words
and the boundaries between them. Implementation choices live in the SAD and ADRs;
behaviour lives in PRD.md.

Multi-context repos: each bounded context has its own CONTEXT.md at its root path
(registered in CONTEXT-MAP.md). System-wide terms that span all contexts live in the
repo-root CONTEXT.md. Never duplicate a term across files — pick one owner.

Terms get fixed inline, the moment they surface in an interview / PRD / review — never
batched «I'll consolidate later». Empty H2 → prune before commit; keep only the sections
that carry real content. ## Glossary is mandatory; the other two are optional.
-->

## Glossary

<!-- One line per term: name · one-sentence canonical definition · one-sentence boundary
     (what it is NOT / the concept it gets confused with). Alphabetical once there are a few. -->
- Order — Оформлене покупцем замовлення, яке містить позиції товарів, загальну суму та статус. NOT ShoppingCart — кошик містить попередньо вибрані товари, які покупець може змінювати до оформлення замовлення.
- OrderItem — Позиція замовлення, яка фіксує товар, його кількість та ціну на момент оформлення замовлення. NOT Product — товар каталогу має актуальні характеристики та ціну, які можуть змінюватися незалежно від раніше оформлених замовлень.
- OrderPlaced — Доменна подія, яка означає, що покупець успішно оформив замовлення. NOT Notification — повідомлення інформує користувача про подію та може бути доставлене пізніше.
- OrderTotal — Загальна вартість усіх позицій замовлення на момент його оформлення. NOT ProductPrice — вартість однієї одиниці конкретного товару в каталозі.
- Гість — покупець, який оформлює замовлення без входу в обліковий запис. NOT Покупець з обліковим записом — магазин уже розпізнав його під час оформлення.
- Згода покупця — явне рішення оформити замовлення за цінами всіх позицій і сумою конкретного переглянутого підсумку. NOT Перегляд підсумку — дає змогу перевірити ціни без оформлення замовлення.
- Підсумок — перелік вибраних товарів із кількістю та поточною ціною одиниці кожного товару і загальною сумою до згоди покупця. NOT OrderTotal — фіксує лише загальну вартість товарів уже оформленого замовлення.
- Підтвердження — результат успішного оформлення з номером замовлення, погодженою сумою та статусом, що засвідчує успіх. NOT Згода покупця — передує оформленню. Подальше сповіщення може надійти пізніше.
- Покупець з обліковим записом — покупець, якого магазин уже розпізнав за його обліковим записом під час оформлення. NOT Гість — оформлює без входу, навіть якщо має обліковий запис.
- Спроба оформлення — одне оформлення від першого перегляду підсумку, включно з повторною згодою після зміни ціни та повторним запитом результату. NOT Нова покупка — покупець явно починає оформлення заново, навіть із тими самими товарами.
