RegisterNetEvent('gsr:server:SetStatus', function(status)
    local src = source
    Player(src).state.gsr = status
end)

-- Example command for Police
RegisterCommand('gsrtest', function(source, args)
    local targetId = tonumber(args[1])
    if not targetId then return end
    
    local hasGSR = Player(targetId).state.gsr
    if hasGSR then
        TriggerClientEvent('ox_lib:notify', source, {title = 'Test Result', description = 'Positive', type = 'error'})
    else
        TriggerClientEvent('ox_lib:notify', source, {title = 'Test Result',