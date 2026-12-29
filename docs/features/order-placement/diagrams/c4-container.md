# C4 L2 · Будова інтернет-магазину під час оформлення замовлення

[Архітектурний документ, §5](../sad.md)

```mermaid
C4Container
    title Оформлення замовлення в ai_learning

    Person(guest, "Гість", "Без входу та контактних даних")
    Person(buyer, "Покупець з обліковим записом", "Уже розпізнаний магазином")

    System_Boundary(shop, "Інтернет-магазин ai_learning") {
        Container(api, "API магазину", "backend-service / Java 25 / Quarkus 3.40.1", "Оформлення замовлень та фонова передача OrderPlaced в одному процесі")
        ContainerDb(db, "База магазину", "PostgreSQL 17", "Кожен контекст володіє своїми даними")
    }

    Rel(guest, api, "Переглядає Підсумок і погоджує ціни із секретом спроби", "HTTPS / JSON")
    Rel(buyer, api, "Оформлює замовлення без повторного входу", "HTTPS / JSON")
    Rel(api, db, "Читає ціни, зберігає спроби, замовлення та події", "Hibernate ORM / JDBC")
```
