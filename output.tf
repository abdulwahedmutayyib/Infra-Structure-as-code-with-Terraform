output "Jenkins-Status" {
    value = aws_instance.Jenkins_server.public_ip
  
}


output "Sonarqube-Status" {
    value = aws_instance.Sonarqube.public_ip
  
}

output "Ansible-Status" {
    value = aws_instance.Ansible_server.public_ip
  
}
output "Garfana-Status" {
    value = aws_instance.Garfana_server.public_ip
}

