resource_group_name     = "TaskboardRG"
resource_group_location = "austriaeast"

app_service_name     = "task-board"
azurerm_service_plan = "task-board-plan"

sql_service_name       = "task-board-sql"
azurerm_mssql_database = "TaskBoardDB"

sql_admin_login = "user01"

firewall_rule_name = "TaskBoardFirewall"

repo_url = "https://github.com/anna585/EXR4"