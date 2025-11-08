@echo off
docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\show_char_columns.sql"
pause
