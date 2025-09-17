#COUNT
# resource "azurerm_resource_group" "rg1" {
#    count = 5
#    name     = "17sep2025-rg1"
#    location = "West Europe"
# }

# #count & count.index
# resource "azurerm_resource_group" "rg1" {
#    count = 5       #Req:5 rg create
#    name     = count.index
#    location = "West Europe"
# }

#count & count.index & interpolation ${s}   1${s} =1s   1${s}d =1sd
#interpolation ${simple}
# example1   1 --->  1${simple} = 1simple 
# example2   1 d ----> 1${simple}d =1simpled

# resource "azurerm_resource_group" "rg1" {
#    count = 5       #Req:5 rg create
#    name     =  "titu-${count.index}" 
#    #count.index = 0,1,2,3,4       
#    location = "West Europe"
# }


# #count & count.index & interpolation ${s} &variable
# resource "azurerm_resource_group" "rg1" {
#    count = 5       #Req:5 rg create
#    name     = "${var.name}-${count.index}"                               
#    location = "West Europe"
# }

# #count + list + count.index + variable 
# resource "azurerm_resource_group" "rg1" {
#    count = 5       
#    name     =  var.name[count.index]                                      #"${var.name}-${count.index}"                               
#    location = "West Europe"
# }

# #count + list + length + count.index + variable 
# resource "azurerm_resource_group" "rg1" {
#    count =   length(var.name)    
#    name     =  var.name[count.index]                                                                   
#    location = "West Europe"
# }


# #count + list + length + count.index + variable 
# resource "azurerm_resource_group" "rg1" {
# #    count =   length(var.name)  #   7 RG create karna hai 
#    name     =  var.name[0]           #titu                          
#    location = "West Europe"
# }

#count + list + length + count.index + variable 
resource "azurerm_resource_group" "rg1" {
   count =   length(var.name)    
   name     =  var.name[count.index]                                                                   
   location = "West Europe"
}

