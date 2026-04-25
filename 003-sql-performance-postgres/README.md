# 003-sql-performance-postgres

Exemplo pratico para comparar uma query lenta vs uma query otimizada em PostgreSQL usando `EXPLAIN ANALYZE`.

## Quick run

```powershell
Copy-Item .env.example .env -Force
docker compose up -d
docker compose exec postgres psql -U app_user -d performance_lab -f /sql/benchmarks/01-non-optimized.sql
docker compose exec postgres psql -U app_user -d performance_lab -f /sql/benchmarks/02-optimized.sql
```

## Links relacionados

- Post: [https://tawanferreira.com](https://tawanferreira.com)
- Video: [https://youtube.com](https://youtube.com)
