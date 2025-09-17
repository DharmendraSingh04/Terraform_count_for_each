# variable "name" {
#     type   = string
#     default = "devops"
# }

variable "name" {
    type   = list(string)
    
    # default = ["devops" , "satya" ,"simple" ,"kumar", "reddy", "azure"] #6 Plan: 6 to add
    # default = ["devops" , "satya" ,"simple" ,"kumar", "reddy"] #5  1 to distroy
    default = ["devops" , "satya" ,"simple" ,"reddy","azure"] #5 
     
     #destroy = "kumar", "reddy", "azure"
     # 2 add or replace
}