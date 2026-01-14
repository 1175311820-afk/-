Migration = Migration or {}

local vehicleTypes = {
    ['automobile'] = 'vehicle',
    ['car'] = 'vehicle',
    ['vehicle'] = 'vehicle',
    ['bike'] = 'vehicle',
    ['heli'] = 'helicopter',
    ['helicopter'] = 'helicopter',
    ['plane'] = 'plane',
    ['boat'] = 'boat',
    ['submarine'] = 'boat',
}
local coppiedVehiclesList = {}
Migration['jg-advancedgarages'] = function(oldTableName, migrationGarage, migrationToImpound)
    MySQL.Async.fetchAll(('SELECT * FROM `%s`'):format(oldTableName), {}, function(result)
        coppiedVehiclesList = result
        if coppiedVehiclesList[1] then
            for k, v in pairs(coppiedVehiclesList) do
                local vehType = vehicleTypes[v.type] or 'vehicle'
                local isImpounded = v.impound and v.impound > 0
                local vehicleData = v.vehicle or v.mods
                local tuningData = v.tuning_data
                if not tuningData then
                    tuningData = json.encode({
                        fuelLevel = v.fuel or 100,
                        engineHealth = v.engine or 1000,
                        bodyHealth = v.body or 1000,
                    })
                end
                local impoundData = nil
                if isImpounded then
                    if v.impound_data and v.impound_data ~= '' then
                        impoundData = v.impound_data
                    else
                        impoundData = json.encode({fine_amount = 0})
                    end
                end
                local garageLocation = migrationGarage
                if not isImpounded and v.in_garage == 1 and v.garage_id and v.garage_id ~= '' then
                    garageLocation = v.garage_id
                end
                -- 使用 REPLACE INTO 避免重复主键冲突（如果记录存在则更新，不存在则插入）
                MySQL.Async.execute(('REPLACE INTO `%s` (`owner`, `plate`, `netid`, `vehicle`, `type`, `garage`, `parking_date`, `impound_date`, `impound_data`, `tuning_data`) VALUES (@owner, @plate, @netid, @vehicle, @type, @garage, @parking_date, @impound_date, @impound_data, @tuning_data)'):format(SV.Database['table:owned_vehicles']), {
                    ['@owner'] = v.owner or v.citizenid, 
                    ['@plate'] = v.plate,
                    ['@netid'] = nil,
                    ['@vehicle'] = vehicleData,
                    ['@type'] = vehType,
                    ['@garage'] = (migrationToImpound or isImpounded) and Config.VehicleTypes[vehType].defaultImpound or garageLocation,
                    ['@parking_date'] = (not migrationToImpound and not isImpounded) and os.time() or nil,
                    ['@impound_date'] = (migrationToImpound or isImpounded) and os.time() or nil,
                    ['@impound_data'] = (migrationToImpound or isImpounded) and (impoundData or json.encode({fine_amount = 0})) or nil,
                    ['@tuning_data'] = tuningData,
                })
            end
            print('Successful migration '.. #coppiedVehiclesList ..' vehicles from jg-advancedgarages.')
        else
            print('No vehicles found in the table ^1' .. oldTableName .. '^7, remember to adjust ^5LAST_OWNED_GARAGES_TABLE^7 in vms_garagesv2/server/migration/_migration.lua')
        end
    end)
end

