-- Loads one of kora_core's shared test helpers (harness.lua, mocks.lua) from a sibling kora_core
-- checkout: .workspace/test/ in the current layout, test/ in older checkouts.
-- Usage: local H = dofile('.workspace/test/kora_core_test.lua')('harness.lua'[, coreRoot])
-- coreRoot defaults to '../kora_core/' (run from this resource's root).
return function(name, coreRoot)
    coreRoot = coreRoot or '../kora_core/'
    for _, dir in ipairs({ '.workspace/test/', 'test/' }) do
        local file = io.open(coreRoot .. dir .. name, 'r')
        if file then
            file:close()
            return dofile(coreRoot .. dir .. name)
        end
    end
    return dofile(coreRoot .. 'test/' .. name)
end
