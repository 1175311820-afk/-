-- ========================================
-- vms_garagesv2 数据库自动初始化脚本
-- 注意：主要初始化逻辑已移至 server/main.lua 的 MySQL.ready 回调中
-- 此文件保留用于手动初始化命令
-- ========================================

-- 注册命令（可手动初始化数据库字段）
RegisterCommand('vms_init_db', function(source, args, rawCommand)
    if source ~= 0 then
        print('[vms_garagesv2] 此命令只能在控制台中使用。')
        return
    end
    
    local tableName = SV.Database['table:owned_vehicles']
    local requiredColumns = {
        { name = 'garage', type = 'VARCHAR(255)', default = 'NULL' },
        { name = 'netid', type = 'INT(11)', default = 'NULL' },
        { name = 'position', type = 'LONGTEXT', default = 'NULL' },
        { name = 'parking_date', type = 'INT(11)', default = 'NULL' },
        { name = 'impound_date', type = 'INT(11)', default = 'NULL' },
        { name = 'impound_data', type = 'LONGTEXT', default = 'NULL' },
        { name = 'garageSpotID', type = 'INT(11)', default = 'NULL' },
        { name = 'tuning_data', type = 'LONGTEXT', default = 'NULL' },
        { name = 'type', type = 'VARCHAR(50)', default = "'vehicle'" },
        { name = 'company', type = 'VARCHAR(255)', default = 'NULL' },
        { name = 'gang', type = 'VARCHAR(12)', default = 'NULL' },
        { name = 'realplate', type = 'VARCHAR(50)', default = 'NULL' },
        { name = 'realplate2', type = 'VARCHAR(50)', default = 'NULL' },
        { name = 'realplate3', type = 'VARCHAR(50)', default = 'NULL' },
        { name = 'agoplate', type = 'LONGTEXT', default = 'NULL' },
        { name = 'agoplate2', type = 'LONGTEXT', default = 'NULL' },
        { name = 'agoplate3', type = 'LONGTEXT', default = 'NULL' },
        { name = 'afterplate', type = 'LONGTEXT', default = 'NULL' },
        { name = 'afterplate2', type = 'LONGTEXT', default = 'NULL' },
        { name = 'afterplate3', type = 'LONGTEXT', default = 'NULL' },
    }
    
    print('^3[vms_garagesv2] ^7手动初始化数据库字段...')
    local addedCount = 0
    
    for _, col in ipairs(requiredColumns) do
        local checkQuery = [[
            SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS 
            WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = ? AND COLUMN_NAME = ?
        ]]
        local exists = MySQL.Sync.fetchScalar(checkQuery, { tableName, col.name })
        
        if not exists or exists == 0 then
            local alterQuery = string.format(
                "ALTER TABLE `%s` ADD COLUMN `%s` %s DEFAULT %s",
                tableName, col.name, col.type, col.default
            )
            local success = pcall(function()
                MySQL.Sync.execute(alterQuery, {})
            end)
            if success then
                print('^2[vms_garagesv2] ^7添加字段: ^3' .. col.name .. '^7')
                addedCount = addedCount + 1
            end
        end
    end
    
    if addedCount > 0 then
        print('^2[vms_garagesv2] ^7初始化完成！添加了 ^3' .. addedCount .. '^7 个字段。')
    else
        print('^2[vms_garagesv2] ^7所有字段已存在，无需添加。')
    end
end, true)

