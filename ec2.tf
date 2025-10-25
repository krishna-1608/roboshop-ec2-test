module "catalogue"{
    source = "../terraform-Aws-Instance-module"
    ami_id = "ami-09c813fb71547fc4f"
    sg_ids =  ["sg-07e183e8018b9fafa"]
    instance_type = "t3.micro"
    tags = {
        Name = "module-Demo-ec2"
    }
}

output "pub-ip" {
    value = module.catalogue.public-ip 
}

output "Private-ip" {
    value = module.catalogue.private-ip  
}

output "Id" {
    value = module.catalogue.instance-id 
}