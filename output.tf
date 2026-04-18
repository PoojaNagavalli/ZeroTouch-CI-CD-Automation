output "jenkins_ip" {
  value = aws_instance.jenkins.public_ip
}

output "nexus_ip" {
  value = aws_instance.nexus.public_ip
}

output "tomcat_ip" {
  value = aws_instance.tomcat.public_ip
}