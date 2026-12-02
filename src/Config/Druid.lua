local _, smb = ...

-- The Druid page. See Config.lua for what each list does.
smb.classConfigs.DRUID = {
    categories = {
        { name = "Custom" },
        { name = "Forms", menuLast = true, spells = {
            "Cat Form",
            "Bear Form",
            "Dire Bear Form",
            "Travel Form",
            "Aquatic Form",
            "Moonkin Form",
        } },
        { name = "Damage", cooldownSteps = true, spells = {
            "Wrath",
            "Starfire",
            "Moonfire",
            "Insect Swarm",
            "Hurricane",
            "Faerie Fire",
        } },
        { name = "Cat", cooldownSteps = true, spells = {
            "Prowl",
            "Shred",
            "Rake",
            "Rip",
            "Ferocious Bite",
            "Primal Bite",
            "Ravage",
            "Pounce",
            "Claw",
            "Tiger's Fury",
            "Berserk",
            "Dash",
            "Cower",
        } },
        { name = "Bear", cooldownSteps = true, spells = {
            "Maul",
            "Swipe",
            "Lacerate",
            "Faerie Fire (Feral)",
            "Growl",
            "Challenging Roar",
            "Demoralizing Roar",
            "Enrage",
            "Bash",
            "Feral Charge",
            "Frenzied Regeneration",
        } },
        { name = "Healing", cooldownSteps = true, spells = {
            "Healing Touch",
            "Regrowth",
            "Rejuvenation",
            "Wild Growth",
            "Swiftmend",
            "Tranquility",
            "Nature's Swiftness",
            "Rebirth",
            "Revive",
        } },
        { name = "Utility", spells = {
            "Entangling Roots",
            "Hibernate",
            "Soothe Animal",
            "Remove Curse",
            "Abolish Poison",
            "Cure Poison",
            "Innervate",
            "Teleport: Moonglade",
            "Track Humanoids",
            "Shifting Power",
        } },
        { name = "Buffs & Defence", sequence = true, spells = {
            "Mark of the Wild",
            "Gift of the Wild",
            "Thorns",
            "Omen of Clarity",
            "Nature's Grasp",
            "Barkskin",
        } },
    },

    mouseoverEnemy = {
        "Wrath",
        "Starfire",
        "Moonfire",
        "Insect Swarm",
        "Entangling Roots",
        "Faerie Fire",
        "Faerie Fire (Feral)",
        "Hibernate",
        "Soothe Animal",
    },

    mouseoverFriend = {
        "Healing Touch",
        "Regrowth",
        "Rejuvenation",
        "Wild Growth",
        "Swiftmend",
        "Rebirth",
        "Revive",
        "Remove Curse",
        "Abolish Poison",
        "Cure Poison",
        "Innervate",
        "Mark of the Wild",
        "Gift of the Wild",
        "Thorns",
    },

    buffs = {
        "Mark of the Wild",
        "Thorns",
    },

    cursor = {
        "Hurricane",
    },

    cooldowns = {
        "Nature's Swiftness",
        "Berserk",
    },

    offGcd = {
        "Nature's Swiftness",
    },

    channeled = {
        "Tranquility",
        "Hurricane",
    },

    revives = {
        "Rebirth",
        "Revive",
    },

    stealth = {
        "Prowl",
    },

    forms = {
        { name = "Caster", section = "Damage" },
        { name = "Cat", spells = { "Cat Form" } },
        { name = "Bear", spells = { "Dire Bear Form", "Bear Form" } },
        { name = "Travel", spells = { "Travel Form" } },
        { name = "Aquatic", spells = { "Aquatic Form" } },
    },

    extraSpells = {
        5487, -- Bear Form
        768, -- Cat Form
        1066, -- Aquatic Form
        8946, -- Cure Poison
        18960, -- Teleport: Moonglade
        1322605, -- Shifting Power
    },

    custom = {
        -- shifts back to caster form from any form; the forms' "Stay In Form On Recast" casts no longer do. Its
        -- right-click menu picks a form to shift into first from caster form, breaking snares: one press
        -- shifts in, the next shifts out. The /cast comes first: shifting in takes effect a moment later, so the
        -- /cancelform [form] after it doesn't see the new form on the same press
        { name = "No Form", category = "Forms", icon = "Interface\\Icons\\Spell_Nature_WispSplode",
          choice = { title = "Shift In From Caster Form",
                     choices = { "None", "Travel Form (Cat indoors)", "Cat Form", "Bear Form" } },
          body = function(pick)
              local cat = smb.formSlot("Cat Form") and "Cat Form"
              local travel = smb.formSlot("Travel Form") and "Travel Form"
              local bear = smb.formSlot("Dire Bear Form") and "Dire Bear Form"
                  or smb.formSlot("Bear Form") and "Bear Form"
              local cast
              if pick == "Travel Form (Cat indoors)" then
                  if travel and cat then
                      cast = "[noform,indoors] Cat Form; [noform] Travel Form"
                  elseif travel or cat then
                      cast = "[noform] " .. (travel or cat)
                  end
              elseif pick == "Cat Form" and cat then
                  cast = "[noform] Cat Form"
              elseif pick == "Bear Form" and bear then
                  cast = "[noform] " .. bear
              end
              if not cast then return "/cancelform" end
              return "#showtooltip\n/cast " .. cast .. "\n/cancelform [form]"
          end,
          description = "Shifts you out of any form, back to caster form. Right-click to pick a form it shifts"
              .. " you into from caster form, breaking snares, so pressing it twice shifts in and back out." },
        -- built from the forms learned, so its form number follows the stance bar: Aquatic Form while swimming,
        -- else Travel Form, or Cat Form indoors or until Travel Form is learned, then Dash once in Cat Form (when
        -- learned). A bare #showtooltip, so the button shows the spell it would cast
        { name = "Smart Travel",
          body = function()
              local cat = smb.formSlot("Cat Form")
              local travel = smb.formSlot("Travel Form") and true
              local picks = {}
              if smb.formSlot("Aquatic Form") then picks[#picks + 1] = "[swimming] !Aquatic Form" end
              if cat and smb.knowsSpell("Dash") then
                  picks[#picks + 1] = (travel and "[indoors,form:" or "[form:") .. cat .. "] Dash"
              end
              if cat then picks[#picks + 1] = (travel and "[indoors] " or "") .. "!Cat Form" end
              if travel then picks[#picks + 1] = "!Travel Form" end
              if #picks == 0 then picks[1] = "!Travel Form" end -- no form learned yet
              local shown = travel and "Travel Form" or cat and "Cat Form" or "Aquatic Form"
              return "#showtooltip\n/cast " .. table.concat(picks, "; "), shown
          end },
    },
}
