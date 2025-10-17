variable "instances" {
    type = list
    default = [ "mongodb", "redis", "rabbitmq" , "mysql" ]
}

variable "zone_id" {
    default = "Z00567342XXYQ4M01AREL"
}

variable "domain_name" {
    default = "bharathgaveni.fun"
  
}