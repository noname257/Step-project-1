export DEBIAN_FRONTEND="noninteractive"
useradd -m -s /bin/bash petclinic
DEBIAN_FRONTEND=noninteractive apt-get clean -y
DEBIAN_FRONTEND=noninteractive sudo apt update -y
DEBIAN_FRONTEND=noninteractive apt-get install -y openjdk-21-jdk git
echo export DB_HOST="$4" >> /home/petclinic/.bashrc
echo export DB_NAME="$3" >> /home/petclinic/.bashrc
echo export DB_USER="$1" >> /home/petclinic/.bashrc
echo export DB_PASS="$2" >> /home/petclinic/.bashrc
echo export DB_PORT="$5" >> /home/petclinic/.bashrc


su - petclinic << EOF

    cd /home/petclinic && mkdir PROJECT_DIR && cd PROJECT_DIR
    git clone https://$7:$6@gitlab.com/dan-it/groups/devops_soft.git
    cd devops_soft/forStep1/PetClinic
    chmod +x mvnw
    ./mvnw package
    mv target/*.jar /home/petclinic/petclinic.jar
    nohup java -jar /home/petclinic/petclinic.jar > /home/petclinic/petclinic.log 2>&1 &
EOF