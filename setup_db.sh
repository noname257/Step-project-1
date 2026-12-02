export DEBIAN_FRONTEND="noninteractive"
apt-get update -y
DEBIAN_FRONTEND=noninteractive  apt-get install -y mysql-server
sed -i 's/127.0.0.1/0.0.0.0/' /etc/mysql/mysql.conf.d/mysqld.cnf
systemctl restart mysql
mysql -e "CREATE DATABASE $3; CREATE USER '$1'@'192.168.56.10' IDENTIFIED BY '$2'; GRANT ALL PRIVILEGES ON $3.* TO '$1'@'192.168.56.10'; FLUSH PRIVILEGES;"
