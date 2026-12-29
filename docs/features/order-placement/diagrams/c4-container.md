# C4 L2 · Будова інтернет-магазину під час оформлення замовлення

[Архітектурний документ, §5](../sad.md)

```mermaid
C4Container
    title Оформлення замовлення в ai_learning

    Person(guest, "Гість", "Без входу та контактних даних")
    Person(buyer, "Покупець з обліковим записом", "Уже розпізнаний магазином")

    Container_Boundary(app, "ai_learning — один процес Quarkus") {
        Container(api, "API магазину", "Java 25 / Quarkus REST", "Підсумок, згода та Підтвердження")
        Container(commerce, "Commerce", "Java 25", "Спроба, доступ, згода та замовлення")
        Container(catalog, "Catalog", "Java 25", "Товари й актуальні ціни")
        Container(relay, "Видавець Outbox", "Commerce / infra", "Фонова передача та повтори")
        Container(billing, "Billing", "Java 25", "Одержувач OrderPlaced")
        Container(notifications, "Notifications", "Java 25", "Одержувач OrderPlaced")
    }

    ContainerDb(db, "База магазину", "PostgreSQL 17", "Кожен контекст володіє своїми даними")

    Rel(guest, api, "Оформлення за секретом спроби", "HTTPS / JSON")
    Rel(buyer, api, "Оформлення без повторного входу", "HTTPS / JSON")
    Rel(api, commerce, "Передає запит і дані для перевірки доступу", "Вхідний порт")
    Rel(commerce, catalog, "Перевіряє ціни", "Порти через bootstrap")
    Rel(catalog, db, "Читає та захищає ціни", "Hibernate ORM")
    Rel(commerce, db, "Зберігає спробу, замовлення й подію", "Hibernate ORM")
    Rel(relay, db, "Читає події й фіксує доставку", "Hibernate ORM")
    Rel(relay, billing, "OrderPlaced", "Внутрішня шина")
    Rel(relay, notifications, "OrderPlaced", "Внутрішня шина")
```
