import sys
import importlib.metadata as md

print("Python", sys.version.split()[0])

for pkg in [
    "pandas", "polars", "duckdb", "pyarrow",
    "psycopg", "pyspark", "dbt-core", "dbt-duckdb",
    "confluent-kafka", "pytest"
]:
    try:
        print(f"{pkg:16} {md.version(pkg)}")
    except md.PackageNotFoundError:
        print(f"{pkg:16} Not installed")