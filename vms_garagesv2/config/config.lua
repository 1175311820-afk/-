Config = {}

-- ███████╗██████╗  █████╗ ███╗   ███╗███████╗██╗    ██╗ ██████╗ ██████╗ ██╗  ██╗
-- ██╔════╝██╔══██╗██╔══██╗████╗ ████║██╔════╝██║    ██║██╔═══██╗██╔══██╗██║ ██╔╝
-- █████╗  ██████╔╝███████║██╔████╔██║█████╗  ██║ █╗ ██║██║   ██║██████╔╝█████╔╝ 
-- ██╔══╝  ██╔══██╗██╔══██║██║╚██╔╝██║██╔══╝  ██║███╗██║██║   ██║██╔══██╗██╔═██╗ 
-- ██║     ██║  ██║██║  ██║██║ ╚═╝ ██║███████╗╚███╔███╔╝╚██████╔╝██║  ██║██║  ██╗
-- ╚═╝     ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝     ╚═╝╚══════╝ ╚══╝╚══╝  ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝
local frameworkAutoFind = function()
    if GetResourceState('es_extended') ~= 'missing' then
        return "ESX"
    elseif GetResourceState('qb-core') ~= 'missing' then
        return "QB-Core"
    end
end

Config.Core = frameworkAutoFind()
Config.CoreExport = function()
    if Config.Core == "ESX" then
        return exports['es_extended']:getSharedObject()
    elseif Config.Core == "QB-Core" then
        return exports['qb-core']:GetCoreObject()
    end
end

---@field PlayerLoaded string: ESX框架使用: "esx:playerLoaded" / QB-Core框架使用: "QBCore:Client:OnPlayerLoaded"
Config.PlayerLoaded = Config.Core == "ESX" and "esx:playerLoaded" or "QBCore:Client:OnPlayerLoaded"  

---@field PlayerLogoutServer string: ESX框架使用: "esx:playerDropped" / QB-Core框架使用: "QBCore:Server:OnPlayerUnload"
Config.PlayerLogoutServer = Config.Core == "ESX" and "esx:playerDropped" or "QBCore:Server:OnPlayerUnload"

---@field PlayerSetJob string: ESX框架使用: "esx:setJob" / QB-Core框架使用: "QBCore:Client:OnJobUpdate"
Config.PlayerSetJob = Config.Core == "ESX" and "esx:setJob" or "QBCore:Client:OnJobUpdate"

---@field PlayerSetGang string: ESX框架使用: "esx:setJob2" / QB-Core框架使用: "QBCore:Client:OnGangUpdate"
Config.PlayerSetGang = Config.Core == "ESX" and "esx:setJob2" or "QBCore:Client:OnGangUpdate"



-- ███╗   ███╗ █████╗ ██╗███╗   ██╗    ███████╗███████╗████████╗████████╗██╗███╗   ██╗ ██████╗ ███████╗
-- ████╗ ████║██╔══██╗██║████╗  ██║    ██╔════╝██╔════╝╚══██╔══╝╚══██╔══╝██║████╗  ██║██╔════╝ ██╔════╝
-- ██╔████╔██║███████║██║██╔██╗ ██║    ███████╗█████╗     ██║      ██║   ██║██╔██╗ ██║██║  ███╗███████╗
-- ██║╚██╔╝██║██╔══██║██║██║╚██╗██║    ╚════██║██╔══╝     ██║      ██║   ██║██║╚██╗██║██║   ██║╚════██║
-- ██║ ╚═╝ ██║██║  ██║██║██║ ╚████║    ███████║███████╗   ██║      ██║   ██║██║ ╚████║╚██████╔╝███████║
-- ╚═╝     ╚═╝╚═╝  ╚═╝╚═╝╚═╝  ╚═══╝    ╚══════╝╚══════╝   ╚═╝      ╚═╝   ╚═╝╚═╝  ╚═══╝ ╚═════╝ ╚══════╝
---@field AutoExecuteQuery boolean: 自动创建vms_garagesv2所需的数据库表
Config.AutoExecuteQuery = true

---@field Debug boolean
Config.Debug = true         -- 启用各类系统事件的调试信息打印。


---@field DebugPolyZone boolean
-- **[开发者选项]** 启用PolyZone区域注册的调试模式。
-- 如果设为true，开发者会看到停车场区域的可视化轮廓，便于创建和调整新的停车区域。
-- 如果设为false，不会显示任何调试可视化效果。
Config.DebugPolyZone = false -- 启用PolyZone调试模式（仅用于开发阶段）


---@field DefaultRoutingBucket number
-- 定义所有玩家的默认**路由桶（routing bucket）**。
-- 路由桶系统将玩家隔离到服务器内不同的"实例"（虚拟世界）中。
-- 默认情况下，所有玩家共享同一个桶（值为`0`），意味着他们可以正常看到彼此。
-- 如果修改此值，只有处于同一个桶中的玩家才能相互交互。
Config.DefaultRoutingBucket = 0 -- 默认路由桶（0 = 共享世界）


---@field VehiclePropertiesStateBag string
-- 用于更新和同步载具属性的**状态袋（state bag）** 名称。
-- 除非你是高级开发者且明确知道修改后果，否则**不应**修改此选项。
-- 如果你使用其他载具状态系统，可能需要更改此值。
-- 如果你使用qbx_core框架，应设置为: Config.VehiclePropertiesStateBag = "ox_lib:setVehicleProperties"
Config.VehiclePropertiesStateBag = "VehicleProperties" -- 推荐的默认值


---@field ForcePropertiesSync boolean
-- 每次离开载具时，都会尝试同步载具属性，这也可能导致车门关闭，甚至再次造成车窗/轮胎破损。
Config.ForcePropertiesSync = false


---@field RegisterStateBag boolean
-- 在**ESX**框架中，此功能已内置，因此**无需注册**（且不应启用，避免冲突）。
-- 在**QB-Core**框架中，此功能默认不存在，因此**必须**注册以确保载具属性被正确存储和同步。
-- 使用**QBX-Core**框架时，应配置为: Config.RegisterStateBag = false
-- **vms_garagesV2会自动为QB-Core处理此设置**，因此用户**不应**修改此值，除非完全理解修改后果。
-- **警告：** 错误的修改会破坏载具属性同步功能。
Config.RegisterStateBag = Config.Core == "QB-Core" -- QB-Core必需启用，ESX和qbx_core无需启用

Config.UseMarkers = true -- 使用标记（Marker）显示交互点
Config.UseText3D = false -- 使用3D文字显示交互点
Config.UseHelpNotify = true -- 使用ESX.ShowHelpNotification显示提示（仅适用于ESX框架）

---@class Marker Below you can configure the markers for each point
Config.Marker = {
    ['management_business'] = {
        distanceSee = 10.0,
        distanceAccess = 1.8,
        type = 36,
        color = {50, 168, 82, 175},
        rotation = vec(0.0, 0.0, 0.0),
        scale = vec(0.5, 0.5, 0.5),
        bobUpAndDown = true,
        rotate = true,
        textureDict = nil,
        textureName = nil,
        drawOnEnts = false,
    },
    ['enter_garage_veh'] = {
        distanceSee = 10.0,
        distanceAccess = 1.8,
        type = 36,
        color = {50, 168, 82, 175},
        rotation = vec(0.0, 0.0, 0.0),
        scale = vec(0.5, 0.5, 0.5),
        bobUpAndDown = true,
        rotate = true,
        textureDict = nil,
        textureName = nil,
        drawOnEnts = false,
    },
    ['enter_garage'] = {
        distanceSee = 12.0,
        distanceAccess = 1.8,
        type = 20,
        color = {50, 168, 82, 175},
        rotation = vec(0.0, 0.0, 0.0),
        scale = vec(0.2, 0.2, 0.2),
        bobUpAndDown = true,
        rotate = true,
        textureDict = nil,
        textureName = nil,
        drawOnEnts = false,
    },
    ['exit_garage_veh'] = {
        distanceSee = 10.0,
        distanceAccess = 1.8,
        type = 36,
        color = {255, 168, 82, 175},
        rotation = vec(0.0, 0.0, 0.0),
        scale = vec(0.5, 0.5, 0.5),
        bobUpAndDown = true,
        rotate = true,
        textureDict = nil,
        textureName = nil,
        drawOnEnts = false,
    },
    ['exit_garage'] = {
        distanceSee = 12.0,
        distanceAccess = 1.8,
        type = 20,
        color = {255, 168, 82, 175},
        rotation = vec(0.0, 0.0, 0.0),
        scale = vec(0.2, 0.2, 0.2),
        bobUpAndDown = true,
        rotate = true,
        textureDict = nil,
        textureName = nil,
        drawOnEnts = false,
    },
    ['garage_menu'] = {
        distanceSee = 10.0,
        distanceAccess = 1.8,
        type = 20,
        color = {50, 168, 82, 175},
        rotation = vec(0.0, 180.0, 0.0),
        scale = vec(0.2, 0.2, 0.2),
        bobUpAndDown = true,
        rotate = true,
        textureDict = nil,
        textureName = nil,
        drawOnEnts = false,
    },
    ['return_vehicle'] = {
        distanceSee = 25.0,
        distanceAccess = 3.5,
        type = 21,
        color = {50, 168, 82, 175},
        rotation = vec(0.0, 180.0, 0.0),
        scale = vec(0.8, 0.8, 0.8),
        bobUpAndDown = false,
        rotate = true,
        textureDict = nil,
        textureName = nil,
        drawOnEnts = false,
    },
    ['impound'] = {
        distanceSee = 10.0,
        distanceAccess = 1.8,
        type = 29,
        color = {50, 168, 82, 175},
        rotation = vec(0.0, 0.0, 0.0),
        scale = vec(0.2, 0.2, 0.2),
        bobUpAndDown = true,
        rotate = true,
        textureDict = nil,
        textureName = nil,
        drawOnEnts = false,
    },
    ['parking_space'] = {
        distanceSee = 5.0,
        distanceAccess = 1.8,
        type = 21,
        color = {20, 240, 10, 175},
        rotation = vec(180.0, 0.0, 0.0),
        scale = vec(0.2, 0.2, 0.2),
        bobUpAndDown = false,
        rotate = true,
        textureDict = nil,
        textureName = nil,
        drawOnEnts = false,
    },
    ['pay_station'] = {
        distanceSee = 10.0,
        distanceAccess = 1.8,
        type = 29,
        color = {50, 168, 82, 175},
        rotation = vec(0.0, 0.0, 0.0),
        scale = vec(0.2, 0.2, 0.2),
        bobUpAndDown = false,
        rotate = true,
        textureDict = nil,
        textureName = nil,
        drawOnEnts = false,
    },
}

---@class Blips Below you can configure blips for each garage and impound
Config.Blips = {
    ['impound:vehicle'] = {
        sprite = 317,
        display = 4,
        scale = 0.9,
        color = 41,
        name = "车辆扣押场"
    },
    
    ['free_garage:vehicle'] = {
        sprite = 357,
        display = 4,
        scale = 0.9,
        color = 3,
        name = "免费车库"
    },
    ['free_garage:boat'] = {
        sprite = 356,
        display = 4,
        scale = 0.9,
        color = 3,
        name = "免费游艇库"
    },
    ['free_garage:plane'] = {
        sprite = 359,
        display = 4,
        scale = 0.9,
        color = 3,
        name = "免费飞机库"
    },
    ['free_garage:helicopter'] = {
        sprite = 360,
        display = 4,
        scale = 0.9,
        color = 3,
        name = "免费直升机库"
    },

    ['paid_garage:vehicle'] = {
        sprite = 369,
        display = 4,
        scale = 0.9,
        color = 11,
        name = "付费车库"
    },
    ['paid_garage:boat'] = {
        sprite = 371,
        display = 4,
        scale = 0.9,
        color = 11,
        name = "付费游艇库"
    },
    ['paid_garage:plane'] = {
        sprite = 372,
        display = 4,
        scale = 0.9,
        color = 11,
        name = "付费飞机库"
    },
    ['paid_garage:helicopter'] = {
        sprite = 370,
        display = 4,
        scale = 0.9,
        color = 11,
        name = "付费直升机库"
    },

    ['rent_garage:vehicle'] = {
        sprite = 369,
        display = 4,
        scale = 0.9,
        color = 12,
        name = "租赁车库"
    },
    ['rent_garage:boat'] = {
        sprite = 371,
        display = 4,
        scale = 0.9,
        color = 12,
        name = "租赁游艇库"
    },
    ['rent_garage:plane'] = {
        sprite = 372,
        display = 4,
        scale = 0.9,
        color = 12,
        name = "租赁飞机库"
    },
    ['rent_garage:helicopter'] = {
        sprite = 370,
        display = 4,
        scale = 0.9,
        color = 12,
        name = "租赁直升机库"
    },

    ['job_garage'] = {
        sprite = 357,
        display = 4,
        scale = 0.9,
        color = 38,
        name = "职业车库"
    },
}


--  ██████╗ ██████╗ ███╗   ██╗███████╗██╗ ██████╗ ██╗   ██╗██████╗  █████╗ ████████╗██╗ ██████╗ ███╗   ██╗
-- ██╔════╝██╔═══██╗████╗  ██║██╔════╝██║██╔════╝ ██║   ██║██╔══██╗██╔══██╗╚══██╔══╝██║██╔═══██╗████╗  ██║
-- ██║     ██║   ██║██╔██╗ ██║█████╗  ██║██║  ███╗██║   ██║██████╔╝███████║   ██║   ██║██║   ██║██╔██╗ ██║
-- ██║     ██║   ██║██║╚██╗██║██╔══╝  ██║██║   ██║██║   ██║██╔══██╗██╔══██║   ██║   ██║██║   ██║██║╚██╗██║
-- ╚██████╗╚██████╔╝██║ ╚████║██║     ██║╚██████╔╝╚██████╔╝██║  ██║██║  ██║   ██║   ██║╚██████╔╝██║ ╚████║
--  ╚═════╝ ╚═════╝ ╚═╝  ╚═══╝╚═╝     ╚═╝ ╚═════╝  ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝   ╚═╝ ╚═════╝ ╚═╝  ╚═══╝
---@field AllowAllToParking boolean
-- 决定**任意**玩家是否可将载具停入公共停车场（不受所有权限制）。
-- 设为 `true` 时，玩家可停放任何其驾驶的载具（即使并非载具所有者）。
-- 设为 `false` 时，仅载具所有者（或授权的职业成员）可停放该载具。
Config.AllowAllToParking = false -- 仅允许载具所有者停放载具


---@field AllowAllToPullOut boolean  
-- 决定**任意**玩家是否可从停车场取出载具。
Config.AllowAllToPullOut = false -- 仅载具所有者可取出其停放的载具


---@field AllowParkingCompanyVehiclesEverywhere boolean
-- 允许公司/帮派载具（如救护车、警车）停放在**任意位置**，而非仅限指定的公司停车场。
-- 设为 `true` 时，职业载具可停入任意停车场。
-- 设为 `false` 时，职业载具仅可停入其指定的**公司/帮派车库**。
Config.AllowParkingCompanyVehiclesEverywhere = true -- 允许公司载具停放在任意位置


---@field PreventExplosionOfParkedVehicles boolean
-- 防止爆炸影响已停放的载具。
-- 设为 `true` 时，已停放的载具不会因爆炸被摧毁。
-- 设为 `false` 时，已停放的载具可能因爆炸影响被摧毁。
Config.PreventExplosionOfParkedVehicles = true -- 保护已停放载具免受爆炸破坏


---@field AllowRecoveryBurnedVehicles boolean
-- 允许玩家从扣押场**找回被烧毁的载具**。
-- 设为 `true` 时，即使已摧毁的载具也可被取回。
-- 设为 `false` 时，被烧毁的载具无法找回。
Config.AllowRecoveryBurnedVehicles = true -- 允许找回被烧毁的载具

---@field AllowRecoveryVehiclesFromWater boolean
-- 允许从扣押场找回**沉入水中**的载具。
-- ⚠ **注意：** 此功能处于**测试阶段**，且仅适用于**海洋**（不适用于湖泊或河流）。
Config.AllowRecoveryVehiclesFromWater = true -- 允许找回沉没的载具（仅限海洋）


---@field AllowTransferBetweenGarages boolean
-- 启用通过游戏内菜单将载具**在不同车库间转移**的功能。
-- 设为 `true` 时，玩家可支付费用将载具从一个车库移至另一个车库。
Config.AllowTransferBetweenGarages = true -- 启用车库间转移功能
Config.TransferBetweenGaragesPrice = 500 -- 载具转移至其他车库的费用


---@field AllowLockpickParkedVehicle boolean
-- 决定玩家是否可**撬锁**已停放的载具并将其开走。
-- **此设置不会完全禁用撬锁功能**——仅影响被撬锁的已停放载具是否可被开走。
-- 设为 `false` 时，即使玩家撬锁成功，也无法驾驶被盗的已停放载具。
-- 若需**完全禁用撬锁功能**，必须修改对应的撬锁脚本。
Config.AllowLockpickParkedVehicle = true -- 允许驾驶被盗的已停放载具


---@field VehiclesLoadDistance number
-- 已停放载具的**渲染距离**（单位：米）。
-- - **推荐值：** `25米`（性能与可见性的最佳平衡）
-- - 数值越低，性能越好，但载具会更快从视野中消失。
-- - 数值越高，载具在更远距离仍可见，但可能影响性能。
Config.VehiclesLoadDistance = 25 -- 已停放载具的可见距离


---@field ClearCacheOfVehicleModels boolean
-- 生成载具后清除**载具模型缓存**。
-- **大型服务器推荐启用**（尤其是包含大量自定义载具的服务器），可防止长时间运行后出现贴图丢失。
Config.ClearCacheOfVehicleModels = true -- 防止因载具缓存导致的贴图丢失


---@field InstantVehicleLoading boolean
-- 进入停车场PolyZone区域时**立即加载所有已停放载具**，而非逐步加载。
-- - **测试功能：** 对于拥有大量已停放自定义载具的服务器，其性能影响尚不明确。
-- - **谨慎使用：** 若一次性生成过多载具，可能导致资源占用峰值或轻微卡顿。
Config.InstantVehicleLoading = true


---@field WaitForProperties boolean
-- **(仅适用于QB-Core/QBX-Core)** 确保载具属性（如损坏、改装件、车漆）被正确应用。
-- 若生成的载具丢失改装件，请**启用此选项**。
Config.WaitForProperties = true -- 确保载具属性被正确应用


---@field WaitForPropertiesTime number
-- 应用载具属性前的**延迟时间（单位：毫秒）**。
-- 若属性**加载异常**，请增大此数值。
-- **推荐值：** 500（半秒）。
Config.WaitForPropertiesTime = 500 -- 应用载具属性前的延迟时间


---@field DisplayParkingTimer boolean
-- 显示**计时器**，标注载具已停放的时长。
-- 此功能有助于追踪停车时长，尤其适用于角色扮演场景。
Config.DisplayParkingTimer = true -- 启用停车时长显示
Config.ParkingTimerScale = 0.95 -- 停车计时器UI的缩放比例


---@field MaxSpeedToPark number
-- 玩家可停放载具的**最高速度**（单位：GTA的 `GetEntitySpeed` 单位）。
-- 此设置防止玩家在高速行驶时停放载具。
-- - 3.0 约等于 **11 公里/小时（7 英里/小时）**，模拟低速停车操作。
Config.MaxSpeedToPark = 3.0 -- 玩家可停放载具的最高速度

---@class VehicleTypes
-- 定义不同的载具分类及其默认扣押场位置。
Config.VehicleTypes = {
    ['vehicle'] = {
        name = "vehicle", -- 内部名称（对应数据库列 `type`）
        label = "汽车", -- 显示名称
        defaultImpound = "Impound1", -- 未停放载具将被移至该扣押场（内部标识保留不变）
        autoAddToImpoundAfterRestart = true -- 服务器重启后，自动将未停放载具移至扣押场
    },
    ['boat'] = {
        name = "boat",
        label = "游艇",
        defaultImpound = "ImpoundBoat",
        autoAddToImpoundAfterRestart = true
    },
    ['plane'] = {
        name = "plane",
        label = "固定翼飞机",
        defaultImpound = "ImpoundPlane",
        autoAddToImpoundAfterRestart = true
    },
    ['helicopter'] = {
        name = "helicopter",
        label = "直升机",
        defaultImpound = "ImpoundHeli",
        autoAddToImpoundAfterRestart = true
    }
}

---@class CustomVehicleLabels
-- 通过载具模型哈希值为特定载具定义自定义显示名称。
-- 适用于将游戏默认载具名称替换为现实品牌名称。
Config.CustomVehicleLabels = {
    [joaat('c63w205')] = 'Mercedes-Benz C63S', -- 自定义载具名称示例
}


---@class AddVehicleKeysOn
-- 指定玩家获取载具钥匙的场景。
-- 由配置文件 config.client.lua 中的 CL.GiveVehicleKeys 函数控制。
Config.AddVehicleKeysOn = {
    -- 从**扣押场**取出载具时获取钥匙
    companyVehFromImpound = true, -- 公司载具
    gangVehFromImpound = true, -- 帮派载具
    privateVehFromImpound = true, -- 私人载具
    
    -- 从**公共停车场**取出载具时获取钥匙
    companyVehFromParking = true, 
    gangVehFromParking = true, 
    privateVehFromParking = true, 

    -- 从**车库**取出载具时获取钥匙
    companyOwnedVehFromGarage = true, -- 公司所有的载具
    companyVehFromGarage = true, -- 通用公司载具
    gangOwnedVehFromGarage = true, -- 帮派所有的载具
    gangVehFromGarage = true, -- 通用帮派载具
    privateVehFromGarage = true -- 私人载具
}


---@class RemoveVehicleKeysOn
-- 指定玩家的载具钥匙被**移除**的场景。
-- 由配置文件 config.client.lua 中的 CL.RemoveVehicleKeys 函数控制。
Config.RemoveVehicleKeysOn = {
    -- 将载具停入**公共停车场**时移除钥匙
    companyVehToParking = false, 
    gangVehToParking = false, 
    privateVehToParking = false, 

    -- 将载具停入**车库**时移除钥匙
    companyOwnedVehToGarage = true, -- 公司所有的载具
    companyVehToGarage = true, -- 通用公司载具
    gangOwnedVehToGarage = true, -- 帮派所有的载具
    gangVehToGarage = true, -- 通用帮派载具
    privateVehToGarage = false -- 私人载具
}
---@class CompanyGrades 在此处填写有权限将私人载具转为公司载具、且可使用 Config.Garages 中已注册职业车库的职位信息
Config.CompanyGrades = {
    ['police'] = {
        ['0'] = { -- 新警员
            label = "新警员",
        },
        ['1'] = { -- 警员
            label = "警员",
        },
        ['2'] = { -- 警长
            label = "警长",
        },
        ['3'] = { -- 中尉
            label = "中尉",
        },
        ['4'] = { -- 老板/主管
            label = "局长",
            isBoss = true, -- 该等级可为员工调配和转移载具
        },
    },
    ['ambulance'] = {
        ['0'] = {
            label = "实习医护员",
        },
        ['1'] = {
            label = "医生",
        },
        ['2'] = {
            label = "主任医师",
        },
        ['3'] = {
            label = "院长",
            isBoss = true, -- 该等级可为员工调配和转移载具
        },
    }
}

---@class GangGrades 在此处填写有权限将私人载具转为帮派载具、且可使用 Config.Garages 中已注册帮派车库的职位信息
Config.GangGrades = {
    ['ballas'] = {
        ['0'] = { -- 普通成员
            label = "普通成员",
        },
        ['1'] = { -- 老板/头目
            label = "帮派头目",
            isBoss = true, -- 该等级可为成员调配和转移载具
        },
    },
}

---@class RandomGarageAnims
-- 定义玩家进入**车库或扣押场**时播放的**随机动画**。
-- 该功能让交互过程更具沉浸感，避免玩家全程静止站立。
Config.RandomGarageAnims = {
    {"rcmnigel1a", "base"},
    {"rcmjosh1", "idle"},
    {"anim@heists@humane_labs@finale@strip_club", "ped_b_celebrate_loop"},
    {"random@street_race", "_car_b_lookout"},
    {"anim@amb@casino@hangout@ped_male@stand@02b@idles", "idle_a"}
}


---@class GiveVehicleCommand 
Config.GiveVehicleCommand = {
    enabled = true,
    oldESX = false,
    name = "givecar",
    groups = 'admin',
    help = "添加载具到车库",
    suggestions = {
        {label = "玩家ID 或 公司的职业名称"},
        {label = "载具类型 (vehicle/boat/helicopter/plane)"},
        {label = "载具模型"},
        {label = "车牌号 (_ 代表空格) (* 最多8个字符，不可使用特殊字符!)"},
    }
}



-- ██╗   ██╗███████╗██╗  ██╗██╗ ██████╗██╗     ███████╗    ██████╗ ███████╗██████╗ ███████╗██╗███████╗████████╗███████╗███╗   ██╗ ██████╗███████╗
-- ██║   ██║██╔════╝██║  ██║██║██╔════╝██║     ██╔════╝    ██╔══██╗██╔════╝██╔══██╗██╔════╝██║██╔════╝╚══██╔══╝██╔════╝████╗  ██║██╔════╝██╔════╝
-- ██║   ██║█████╗  ███████║██║██║     ██║     █████╗      ██████╔╝█████╗  ██████╔╝███████╗██║███████╗   ██║   █████╗  ██╔██╗ ██║██║     █████╗  
-- ╚██╗ ██╔╝██╔══╝  ██╔══██║██║██║     ██║     ██╔══╝      ██╔═══╝ ██╔══╝  ██╔══██╗╚════██║██║╚════██║   ██║   ██╔══╝  ██║╚██╗██║██║     ██╔══╝  
--  ╚████╔╝ ███████╗██║  ██║██║╚██████╗███████╗███████╗    ██║     ███████╗██║  ██║███████║██║███████║   ██║   ███████╗██║ ╚████║╚██████╗███████╗
--   ╚═══╝  ╚══════╝╚═╝  ╚═╝╚═╝ ╚═════╝╚══════╝╚══════╝    ╚═╝     ╚══════╝╚═╝  ╚═╝╚══════╝╚═╝╚══════╝   ╚═╝   ╚══════╝╚═╝  ╚═══╝ ╚═════╝╚══════╝
---@field VehiclePersistence boolean (测试版)
-- 服务器重启或玩家退出后，保留载具在游戏世界中。
-- ⚠️ 该功能目前处于测试阶段 - 可能出现错误或异常行为。
Config.VehiclePersistence = false


---@field PersistenceLocked boolean
-- 决定通过持久化功能重生的载具是否处于锁定状态。
-- 启用时，载具恢复后车门将保持锁定
-- 禁用时，载具重生后为未锁定状态。
-- （例如：服务器重启后 或 载具被删除后）。
Config.PersistenceLocked = false


---@field PersistenceSpawnDelay number
-- PlayerLoaded 事件触发后，持久化载具开始生成前的延迟时间（单位：毫秒）。
-- 有助于避免与玩家加载、路由桶、室内场景及其他资源产生冲突。
Config.PersistenceSpawnDelay = 1000


---@field PersistenceSpawnThrottle number
-- 连续生成持久化载具请求之间的等待时间（单位：毫秒）。
-- 该值用作节流控制，防止多个持久化载具处于生成范围内时，一次性发送大量生成事件。
Config.PersistenceSpawnThrottle = 175


---@class VehiclePersistenceZones
-- 定义特定区域类型内是否允许启用载具持久化。
-- 启用时，位于这些区域内的载具将被保存，并在重启后恢复。
-- 禁用时，这些区域内的载具不会被持久化保存。
Config.VehiclePersistenceZones = {
    Garage = true,   -- 允许在车库区域启用持久化
    Impound = true,  -- 允许在扣押场区域启用持久化
}


Config.refreshpersistence = "refreshpersistence"  ---  刷新持久化数据的命令  如果区域内 持久化数据 没有刷新出来可手动使用此命令进行刷新  

---@class DeletePersistentVehicleCommand 
Config.DeletePersistentVehicleCommand = {
    enabled = Config.VehiclePersistence,
    oldESX = false,
    name = "dvp",
    groups = 'admin',
    help = "删除指定区域内的持久化载具",
    suggestions = {
        {label = "半径范围"},
    }
}



-- ██╗███╗   ███╗██████╗  ██████╗ ██╗   ██╗███╗   ██╗██████╗ 
-- ██║████╗ ████║██╔══██╗██╔═══██╗██║   ██║████╗  ██║██╔══██╗
-- ██║██╔████╔██║██████╔╝██║   ██║██║   ██║██╔██╗ ██║██║  ██║
-- ██║██║╚██╔╝██║██╔═══╝ ██║   ██║██║   ██║██║╚██╗██║██║  ██║
-- ██║██║ ╚═╝ ██║██║     ╚██████╔╝╚██████╔╝██║ ╚████║██████╔╝
-- ╚═╝╚═╝     ╚═╝╚═╝      ╚═════╝  ╚═════╝ ╚═╝  ╚═══╝╚═════╝ 
---@field TowMenuCommand string
-- 玩家打开**拖车菜单**所使用的指令。
-- 示例：若设为 `'tow'`，玩家可在聊天框输入 `/tow` 打开该菜单。
Config.TowMenuCommand = 'tow' -- 打开拖车菜单的默认指令


---@field MaxTowFineAmount number
-- 扣押载具时可设置的**最高**罚款金额。
-- 防止玩家设置过高的罚款金额。
Config.MaxTowFineAmount = 12000 -- 拖车扣押时允许的最高罚款金额


---@field MinTowFineAmount number
-- 扣押载具时可设置的**最低**罚款金额。
-- 若要求最低罚款，可防止罚款被设为负值或零。
Config.MinTowFineAmount = 0 -- 允许的最低罚款金额（设为 `0` 则允许免费扣押）


---@field MaxTowFineCharacters number
-- 罚款**描述/标题**允许的**最大**字符数。
-- 防止罚款描述过长。
Config.MaxTowFineCharacters = 250 -- 罚款描述的最大长度


---@field MinTowFineCharacters number
-- 罚款**描述/标题**允许的**最小**字符数。
-- 确保玩家为罚款提供合理的理由。
Config.MinTowFineCharacters = 0 -- 罚款描述的最小长度


---@class AllowJobImpoundsTakeVehWithoutPaying
-- 定义哪些**职业**可使用拖车菜单并访问扣押场。
-- 每个职业对应特定的扣押场权限。
Config.TowMenuJobsAccess = {
    ['mechanic'] = {
        label = "机械师",
        impoundsAvailable = {
            ['vehicle'] = 'Impound1', -- 默认载具扣押场
            ['boat'] = 'ImpoundBoat', -- 船只扣押场
            ['plane'] = 'ImpoundPlane', -- 飞机扣押场
            ['helicopter'] = 'ImpoundHeli' -- 直升机扣押场
        },
    },
    ['police'] = {
        label = "警察",
        impoundsAvailable = {
            ['vehicle'] = { 
                'ImpoundPolice', -- 警方专用扣押场
                'Impound1' -- 公共通用扣押场
            },
            ['boat'] = 'ImpoundBoat',
            ['plane'] = 'ImpoundPlane',
            ['helicopter'] = 'ImpoundHeli',
        },
    },
}

---@field AllowJobImpoundsTakeVehWithoutPaying boolean: 启用后，对应职业可无需缴费直接从扣押场取出载具（无需车主支付费用）。
Config.AllowJobImpoundsTakeVehWithoutPaying = true

---@class AutomaticImpound 
Config.AutomaticImpound = {
    ['vehicle'] = {
        impounded_by = "城市服务部门",
        fine_title = "将载具停放在非指定区域",
        fine_amount = 200,
    },
    ['boat'] = {
        impounded_by = "城市服务部门",
        fine_title = "将载具停放在非指定区域",
        fine_amount = 400,
    },
    ['plane'] = {
        impounded_by = "城市服务部门",
        fine_title = "将载具停放在非指定区域",
        fine_amount = 2600,
    },
    ['helicopter'] = {
        impounded_by = "城市服务部门",
        fine_title = "将载具停放在非指定区域",
        fine_amount = 2000,
    },
}



-- ██████╗  █████╗ ██╗██████╗     ██████╗  █████╗ ██████╗ ██╗  ██╗██╗███╗   ██╗ ██████╗ ███████╗
-- ██╔══██╗██╔══██╗██║██╔══██╗    ██╔══██╗██╔══██╗██╔══██╗██║ ██╔╝██║████╗  ██║██╔════╝ ██╔════╝
-- ██████╔╝███████║██║██║  ██║    ██████╔╝███████║██████╔╝█████╔╝ ██║██╔██╗ ██║██║  ███╗███████╗
-- ██╔═══╝ ██╔══██║██║██║  ██║    ██╔═══╝ ██╔══██║██╔══██╗██╔═██╗ ██║██║╚██╗██║██║   ██║╚════██║
-- ██║     ██║  ██║██║██████╔╝    ██║     ██║  ██║██║  ██║██║  ██╗██║██║ ╚████║╚██████╔╝███████║
-- ╚═╝     ╚═╝  ╚═╝╚═╝╚═════╝     ╚═╝     ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝╚═╝  ╚═══╝ ╚═════╝ ╚══════╝
---@field NeedPayForParking boolean: 玩家是否需要在停车计时器处支付停车费（后续更新会增加更多相关选项）
Config.NeedPayForParking = true



-- ██╗  ██╗ ██████╗ ██╗   ██╗███████╗███████╗     ██████╗  █████╗ ██████╗  █████╗  ██████╗ ███████╗███████╗
-- ██║  ██║██╔═══██╗██║   ██║██╔════╝██╔════╝    ██╔════╝ ██╔══██╗██╔══██╗██╔══██╗██╔════╝ ██╔════╝██╔════╝
-- ███████║██║   ██║██║   ██║███████╗█████╗      ██║  ███╗███████║██████╔╝███████║██║  ███╗█████╗  ███████╗
-- ██╔══██║██║   ██║██║   ██║╚════██║██╔══╝      ██║   ██║██╔══██║██╔══██╗██╔══██║██║   ██║██╔══╝  ╚════██║
-- ██║  ██║╚██████╔╝╚██████╔╝███████║███████╗    ╚██████╔╝██║  ██║██║  ██║██║  ██║╚██████╔╝███████╗███████║
-- ╚═╝  ╚═╝ ╚═════╝  ╚═════╝ ╚══════╝╚══════╝     ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝╚══════╝
local housingAutoFind = function()
    local housingList = {
        'vms_housing',
        'nolag_properties',
        'qs-housing',
        -- 'add_your_custom',
    }
    
    for _, housing in ipairs(housingList) do
        if GetResourceState(housing) == 'started' then
            return housing
        end
    end

    return nil
end

---@field Housing string:
--[[
    支持的住宅系统列表：
    - vms_housing
    - nolag_properties
    - qs-housing

    * 如果你的住宅系统不在上述列表中，可在 ./server/[housing]/ 目录下自定义适配
]]
Config.Housing = housingAutoFind()

---@field HousingGaragesType string: 住宅车库的默认类型（仅适用于VMS Housing）
Config.HousingGaragesType = 'vehicle'

---@field DebugHouseGaragesZones boolean: 可调试车库所属的住宅区域（可视化区域边界）
Config.DebugHouseGaragesZones = false

---@field VehiclesHouseGaragesAlwaysOpen boolean: 住宅车库内的所有载具是否应始终处于解锁状态（若设为true，玩家盗取其他玩家的载具后可直接使用）
Config.VehiclesHouseGaragesAlwaysOpen = true

---@field RegisterHouseGaragesAutomatically boolean
--[[
    当使用受支持的住宅系统创建新住宅时，自动注册**住宅车库**。
    - 监听住宅创建事件，并立即为新房产创建可用的车库。
    - **无需**通过VMS Garages菜单手动注册。
    - 可在 vms_garagesv2/server/[housing]/ 目录下添加监听器，手动适配其他住宅系统。
    - **推荐：** 若正在使用或计划集成受支持的住宅系统，建议启用（`true`）。
    - 若希望手动控制或无需自动集成住宅系统，可禁用（`false`）。
]]
Config.RegisterHouseGaragesAutomatically = true -- 新建住宅时自动注册车库
-- ███████╗ █████╗ ██╗     ███████╗     █████╗  ██████╗ ██████╗ █████╗ ████████╗███████╗███╗   ███╗███████╗███╗   ██╗████████╗
-- ██╔════╝██╔══██╗██║     ██╔════╝    ██╔══██╗██╔════╝ ██╔══██╗██╔══██╗╚══██╔══╝██╔════╝████╗ ████║██╔════╝████╗  ██║╚══██╔══╝
-- ███████╗███████║██║     █████╗      ███████║██║  ███╗██████╔╝███████║   ██║   █████╗  ██╔████╔██║█████╗  ██╔██╗ ██║   ██║   
-- ╚════██║██╔══██║██║     ██╔══╝      ██╔══██║██║   ██║██╔══██╗██╔══██║   ██║   ██╔══╝  ██║╚██╔╝██║██╔══╝  ██║╚██╗██║   ██║   
-- ███████║██║  ██║███████╗███████╗    ██║  ██║╚██████╔╝██║  ██║██║  ██║   ██║   ███████╗██║ ╚═╝ ██║███████╗██║ ╚████║   ██║   
-- ╚══════╝╚═╝  ╚═╝╚══════╝╚══════╝    ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝   ╚══════╝╚═╝     ╚═╝╚══════╝╚═╝  ╚═══╝   ╚═╝   
---@field UseSaleAgreement boolean: 是否启用脚本内置的载具售卖协议功能
Config.UseSaleAgreement = true

Config.AgreementPaymentMethods = {'cash', 'bank'} -- 售卖协议支持的支付方式（现金/银行）

---@field UseSaleAgreementItem boolean: 是否允许通过物品打开载具售卖协议界面
Config.UseSaleAgreementItem = false
Config.SaleAgreementItem = 'sale_agreement_vehicle' -- 售卖协议对应的物品名称
Config.RemoveSaleAgreementItem = true -- 售卖完成后，从卖家背包移除该物品

---@field UseSaleAgreementCommand boolean: 是否允许通过指令打开载具售卖协议界面
Config.UseSaleAgreementCommand = true
Config.SaleAgreementCommand = 'sellvehicle' -- 打开售卖协议的指令

---@class SaleBlacklistVehicles 可在此处设置禁止玩家售卖的特定载具
Config.SaleBlacklistVehicles = {
    [GetHashKey('rhino')] = true,     -- 犀牛坦克
    [GetHashKey('police')] = true,    -- 警用车辆1
    [GetHashKey('police2')] = true,   -- 警用车辆2
    [GetHashKey('police3')] = true,   -- 警用车辆3
}



-- ██╗      ██████╗  ██████╗ █████╗ ████████╗ ██████╗ ██████╗ 
-- ██║     ██╔═══██╗██╔════╝██╔══██╗╚══██╔══╝██╔═══██╗██╔══██╗
-- ██║     ██║   ██║██║     ███████║   ██║   ██║   ██║██████╔╝
-- ██║     ██║   ██║██║     ██╔══██║   ██║   ██║   ██║██╔══██╗
-- ███████╗╚██████╔╝╚██████╗██║  ██║   ██║   ╚██████╔╝██║  ██║
-- ╚══════╝ ╚═════╝  ╚═════╝╚═╝  ╚═╝   ╚═╝    ╚═════╝ ╚═╝  ╚═╝
---@field AllowImpoundLocator boolean: 允许玩家定位当前已在服务器中生成的扣押载具
Config.AllowImpoundLocator = true
Config.PriceOfLocationCheck = 250 -- 定位载具所需支付的费用

---@field UseVMSTuningLocator boolean: 若使用 vms_tuning 最低版本 v2.0.4，可启用定位器安装功能
Config.UseVMSTuningLocator = false

Config.LocatorBlip = {
    usePreciseLocation = true, -- 是否显示精准位置（false则显示大致范围）

    radiusNotPrecise = 200.0, -- 非精准定位时的范围半径（米）

    showTime = 20000, -- 定位标记在地图上显示的时长（毫秒）

    sprite = 465,     -- 地图标记图标ID
    display = 4,      -- 标记显示方式
    scale = 0.9,      -- 标记缩放比例
    color = 15,       -- 标记颜色

    name = "Located Vehicle" -- 标记名称（建议保留英文或改为“已定位载具”）
}


-- ██╗   ██╗███╗   ███╗███████╗     ██████╗██╗████████╗██╗   ██╗██╗  ██╗ █████╗ ██╗     ██╗     
-- ██║   ██║████╗ ████║██╔════╝    ██╔════╝██║╚══██╔══╝╚██╗ ██╔╝██║  ██║██╔══██╗██║     ██║     
-- ██║   ██║██╔████╔██║███████╗    ██║     ██║   ██║    ╚████╔╝ ███████║███████║██║     ██║     
-- ╚██╗ ██╔╝██║╚██╔╝██║╚════██║    ██║     ██║   ██║     ╚██╔╝  ██╔══██║██╔══██║██║     ██║     
--  ╚████╔╝ ██║ ╚═╝ ██║███████║    ╚██████╗██║   ██║      ██║   ██║  ██║██║  ██║███████╗███████╗
--   ╚═══╝  ╚═╝     ╚═╝╚══════╝     ╚═════╝╚═╝   ╚═╝      ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝╚══════╝
Config.VMSCityHallResource = 'vms_cityhall' -- VMS市政厅资源名称
Config.UseVMSCityHall = GetResourceState(Config.VMSCityHallResource) == 'started' -- 自动检测并启用VMS市政厅集成

---@field UseCityHallVIN boolean: 若玩家通过车库管理菜单订购载具，是否自动生成VIN码（车辆识别码）
Config.UseCityHallVIN = true


-- ██╗  ██╗██╗ █████╗  ██████╗ ██╗  ██╗ █████╗     ██████╗ ███████╗ █████╗ ██╗     ██████╗ ██╗      █████╗ ████████╗███████╗
-- ╚██╗██╔╝██║██╔══██╗██╔═══██╗██║  ██║██╔══██╗    ██╔══██╗██╔════╝██╔══██╗██║     ██╔══██╗██║     ██╔══██╗╚══██╔══╝██╔════╝
--  ╚███╔╝ ██║███████║██║   ██║███████║███████║    ██████╔╝█████╗  ███████║██║     ██████╔╝██║     ███████║   ██║   █████╗  
--  ██╔██╗ ██║██╔══██║██║   ██║██╔══██║██╔══██║    ██╔══██╗██╔══╝  ██╔══██║██║     ██╔═══╝ ██║     ██╔══██║   ██║   ██╔══╝  
-- ██╔╝ ██╗██║██║  ██║╚██████╔╝██║  ██║██║  ██║    ██║  ██║███████╗██║  ██║███████╗██║     ███████╗██║  ██║   ██║   ███████╗
-- ╚═╝  ╚═╝╚═╝╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝    ╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝╚══════╝╚═╝     ╚══════╝╚═╝  ╚═╝   ╚═╝   ╚══════╝
---@field UseXiaohaRealplate boolean: 是否启用 xiaoha_realplate 真实车牌系统集成
-- 启用后，车库系统将优先显示 realplate 字段的真实车牌（如"京A88888"）
-- 禁用则使用原生 plate 字段（游戏默认8位车牌）
-- 设为 true 手动启用，或使用自动检测（注意：资源名称必须匹配）
Config.UseXiaohaRealplate = true -- 手动启用真实车牌系统（如需自动检测请改为: GetResourceState('xiaoha_realplate') == 'started'）

---@field XiaohaRealplateColumns table: xiaoha_realplate 系统在数据库中存储真实车牌的字段名（支持多车牌插槽）
-- 车牌优先级：realplate > realplate2 > realplate3 > 原生plate
-- 系统会按顺序查找第一个非空的真实车牌进行显示
Config.XiaohaRealplateColumns = {
    'realplate',   -- 第一车牌插槽
    'realplate2',  -- 第二车牌插槽
    'realplate3',  -- 第三车牌插槽
}