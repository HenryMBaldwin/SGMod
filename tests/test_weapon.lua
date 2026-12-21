---@diagnostic disable: need-check-nil, param-type-mismatch, missing-fields

local function name(value)
    return {
        ToString = function()
            return value
        end,
    }
end

-- A weapon item whose eight attacks, model and upgrades are named after it.
local function weapon(id)
    return {
        id = id,
        kind = "weapon",
        object = {
            InstanceType = id .. " instance",
            PrimaryAbility = id .. " primary",
            PrimarySprintingAbility = id .. " sprint",
            PrimaryFallingAbility = id .. " falling",
            SecondaryAbility = id .. " secondary",
            SpecialAbility = id .. " special",
            Upgrades = { id .. " upgrade" },
        },
    }
end

local function modifier(attribute, operation, flat, stat, times)
    return {
        Attribute = { AttributeName = name(attribute) },
        ModifierOp = operation,
        ModifierMagnitude = {
            MagnitudeCalculationType = stat and 1 or 0,
            ScalableFloatMagnitude = { Value = flat or 0 },
            AttributeBasedMagnitude = {
                Coefficient = { Value = times or 1 },
                BackingAttribute = { AttributeToCapture = { AttributeName = name(stat or "") } },
            },
        },
    }
end

return {
    {
        "a weapon takes its attacks and upgrades from one weapon, a slot from another and its model from a third",
        function(stub)
            require("sgmod")
            local Weapon = require("sgmod.register.weapon")
            local object = {}
            local path = "/Game/Mods/MyMod/GA_Lunge.GA_Lunge_C"
            stub.loadable[path] = stub.object("GA_Lunge_C", "BlueprintGeneratedClass")
            Weapon.apply(object, {
                attacks = weapon("Hammer"),
                special = weapon("Sword"),
                secondary = path,
                model = weapon("Axe"),
            })
            assert(object.PrimaryAbility == "Hammer primary" and object.PrimarySprintingAbility == "Hammer sprint")
            assert(object.SpecialAbility == "Sword special" and object.SecondaryAbility == stub.loadable[path])
            assert(object.InstanceType == "Axe instance" and object.Upgrades[1] == "Hammer upgrade")

            local mastery = { id = "Finisher", kind = "weapon_mastery", object = "Finisher asset" }
            Weapon.apply(object, { upgrades = { mastery } })
            assert(#object.Upgrades == 1 and object.Upgrades[1] == "Finisher asset")
        end,
    },

    {
        "weapon fields that name nothing in the game are errors",
        function()
            require("sgmod")
            local Weapon = require("sgmod.register.weapon")
            local seed = { id = "Wildfire", kind = "seed", object = {} }
            for _, case in ipairs({
                { { attacks = "weapon:NoSuchWeapon" }, "weapon attacks: the game has no item weapon:NoSuchWeapon" },
                { { model = seed }, "weapon model: Wildfire is not a weapon" },
                { { primary = "/Game/Gone.Gone_C" }, "weapon primary: no class at /Game/Gone.Gone_C" },
                { { attacks = "/Game/A.A_C" }, "weapon attacks must be a weapon" },
            }) do
                local ok, err = pcall(Weapon.apply, {}, case[1])
                assert(not ok and tostring(err):find(case[2], 1, true), tostring(err))
            end
            assert(Weapon.problems(4)[1] == "weapon must be an object")
            assert(
                #Weapon.problems({
                        model = "weapon:Warhammer",
                        upgrades = { "weapon_mastery:Mace.Primary.Finisher" },
                    }) == 0
            )
        end,
    },

    {
        "a weapon's card numbers come from what its effect adds",
        function()
            require("sgmod")
            local Weapon = require("sgmod.register.weapon")
            local added = {}
            local function scaling()
                return {
                    Scalars = {
                        Add = function(_, tag, value)
                            added[#added + 1] = tag.TagName:ToString() .. " " .. value
                        end,
                    },
                }
            end
            local object = setmetatable({}, {
                __newindex = function(self, key, value)
                    value.Scalars = scaling().Scalars
                    rawset(self, key, value)
                end,
            })
            rawset(object, "GameplayEffect", {
                IsValid = function()
                    return true
                end,
                GetCDO = function()
                    return {
                        Modifiers = {
                            modifier("BasePhysicalDamage", 0, 12),
                            modifier("BasePhysicalDamage", 0, 0, "Strength", 0.5),
                            modifier("BasePhysicalDamage", 1, 3),
                            modifier("BaseFatigueDamage", 0, 150),
                            modifier("CritChance", 0, 5),
                        },
                    }
                end,
            })
            Weapon.card(object)
            assert(object.PhysicalDamage.BaseValue == 12 and object.FatigueDamage.BaseValue == 150)
            assert(#added == 1 and added[1] == "Stats.Strength 0.5", table.concat(added, ";"))
            assert(rawget(object, "CritChance") == nil)
        end,
    },
}
