@echo off
cd /d C:\mysql-5.7.44\bin
mysqld.exe --install MySQL57 --defaults-file=C:\mysql-5.7.44\my.ini
net start MySQL57
pause
