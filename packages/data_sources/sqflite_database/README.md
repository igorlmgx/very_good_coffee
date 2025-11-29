# Sqflite Database

Shared Sqflite helpers for Very Good Coffee.

## Responsibilities
- Define `FavoriteCoffeesSchema` including the database name, table, and SQL create script.
- Provide the `SqfliteDatabase` wrapper.
- Expose simple CRUD helpers to repositories.
- Manage on-create callbacks to create the schema.
