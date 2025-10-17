variable "instances" {
    #type = list
    default = [ "mongodb", "redis", "rabbitmq" , "mysql" ]
    # default = {
    #     mongodb = "t3.micro"
    #     redis = "t3.micro"
    #     mysql = "t3.small"
    # }
    #     default = {
    #     mongodb = {
    #         instance_type = "t3.large" # each.value.instance_type when we seperate things for mongodb or redis etc...
    #         ami = "12DJ56536"
    #     }
    #     redis = "t3.micro"
    #     mysql = "t3.small"
    # }
}

variable "zone_id" {
    default = "Z00567342XXYQ4M01AREL"
}

variable "domain_name" {
    default = "bharathgaveni.fun"
}