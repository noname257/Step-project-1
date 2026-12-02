Vagrant.configure("2") do |config|
    db_user = ENV['DB_USER'] || 'petclinic1'
    db_pass = ENV['DB_PASS'] || 'petclinic2'
    db_name = ENV['DB_NAME'] || 'petclinic3'
    db_port = ENV['DB_PORT'] || '3306'
    db_host = ENV['DB_HOST'] || '192.168.56.11'
    git_token = ENV['GIT_TOKEN'] || 'glpat-bJPOcERRQOhNmd1vIrDE3mM6MQpvOjEKdTozaWk5YQ8.01.171hb7xs2'
    git_usr = ENV["GIT_USR"] || 'noname258'

    config.vm.box = "bento/ubuntu-26.04"
    config.vm.define "APP_VM" do |app_vm|
        app_vm.vm.network "forwarded_port", host:8080, guest:8080
        app_vm.vm.provision "shell", path: "setup_app.sh", args: [db_user, db_pass, db_name, db_host, db_port, git_token, git_usr]
        app_vm.vm.network "private_network", ip:"192.168.56.10"
        app_vm.vm.provider "virtualbox" do |vb|
            vb.memory = 2048
            vb.cpus = 2
        end
    end
    config.vm.define "DB_VM" do |db_vm|
        db_vm.vm.network "private_network", ip:"192.168.56.11"
        db_vm.vm.provision "shell", path: "setup_db.sh", args: [db_user, db_pass, db_name]
        db_vm.vm.provider "virtualbox" do |vb|
            vb.memory = 2048
            vb.cpus = 2
        end
    end
end