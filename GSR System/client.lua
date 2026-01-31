local gsrTimer = 0

Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        local ped = PlayerPedId()

        -- Check if player is shooting
        if IsPedShooting(ped) then
            if gsrTimer <= 0 then
                TriggerServerEvent('gsr:server:SetStatus', true)
            end
            gsrTimer = 20 * 60 -- 20 Minutes
        end

        -- Logic to wash GSR off in water
        if gsrTimer > 0 then
            sleep = 5000
            if IsEntityInWater(ped) then
                lib.notify({title = 'GSR', description = 'You are washing your hands...', type = 'inform'})
                Wait(10000) -- Must stay in water for 10 seconds
                if IsEntityInWater(ped) then
                    gsrTimer = 0
                    TriggerServerEvent('gsr:server:SetStatus', false)
                    lib.notify({title = 'GSR', description = 'Your hands are now clean.', type = 'success'})
                end
            end
            gsrTimer = gsrTimer - 5
        end
        Wait(sleep)
    end
end)