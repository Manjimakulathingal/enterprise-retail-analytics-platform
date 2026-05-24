@echo off

echo Running dbt models...
dbt run

echo Running dbt tests...
dbt test

echo Generating documentation...
dbt docs generate

echo Pipeline completed successfully!
pause