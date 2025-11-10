machines = {
    "master" => {"memory" => 1024, "cpus" => 1, "ip" => "100", "image" => "bento/ubuntu-22.04"},
    "node01" => {"memory" => 1024, "cpus" => 1, "ip" => "101", "image" => "bento/ubuntu-22.04"},
    "node02" => {"memory" => 1024, "cpus" => 1, "ip" => "102", "image" => "bento/ubuntu-22.04"},
    "node03" => {"memory" => 1024, "cpus" => 1, "ip" => "103", "image" => "bento/ubuntu-22.04"}
}

Vagrant.configure("2") do |config|
  # Definir master primeiro
  config.vm.define "master" do |machine|
    machine.vm.box = machines["master"]["image"]
    machine.vm.hostname = "master"
    machine.vm.network "private_network", ip: "10.10.10.#{machines["master"]["ip"]}"
    
    machine.vm.provider "virtualbox" do |vb|
      vb.name = "master"
      vb.memory = machines["master"]["memory"]
      vb.cpus = machines["master"]["cpus"]
    end
    
    machine.vm.provision "shell", path: "install-docker-master.sh"
  end

  # Depois definir os workers
  machines.each do |name, conf|
    next if name == "master"
    
    config.vm.define "#{name}" do |machine|
      machine.vm.box = "#{conf['image']}"
      machine.vm.hostname = "#{name}"
      machine.vm.network "private_network", ip: "10.10.10.#{conf['ip']}"
      
      machine.vm.provider "virtualbox" do |vb|
        vb.name = "#{name}"
        vb.memory = conf['memory']
        vb.cpus = conf['cpus']
      end
      
      machine.vm.provision "shell", path: "install-docker-node.sh"
    end
  end
end

