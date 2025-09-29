# Scripts SQL

- `schema_agatha.sql`: crea le tabelle del sistema biblioteca.
- `seed_agatha.sql`: inserta i libri di esempi.

- Importare in MySQL:
  ```bash 
  mysql -u agatha -p biblioteca_agatha < schema_agatha.sql
  mysql -u agatha -p biblioteca_agatha < seed_agatha.sql
  ```
