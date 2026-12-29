--[[
    Carregado ANTES de server/main.lua (ver fxmanifest): a loja de celulares só oferece o que
    existe no ox_inventory, com o nome que o item tem lá.

    MRI: sem o item phone_case a capinha fica na lista do personagem (o modo AsItems = false do
    original). Cadastrar os itens que faltam já basta para eles aparecerem na loja.
]]

local config = require 'configs.config'

if GetResourceState('ox_inventory') ~= 'started' then return end

local ok, items = pcall(function() return exports.ox_inventory:Items() end)
if not ok or type(items) ~= 'table' then return end

local store = config.PhoneStore
store.Items = store.Items or {}

for _, entry in ipairs(config.Phone.Items) do
    local item = items[entry.item]
    if item then
        entry.label = item.label
    else
        store.Items[entry.item] = false
    end
end

if not items[config.Cases.Item or 'phone_case'] then config.Cases.AsItems = false end
