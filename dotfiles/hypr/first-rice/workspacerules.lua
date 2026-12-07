local gaps_on = {}

local function toggleGaps()
	local current_workspace = tostring(hl.get_active_workspace().id)
	local active_opacity = tostring(hl.get_config("decoration.active_opacity"))
	local inactive_opacity = tostring(hl.get_config("decoration.inactive_opacity"))

	gaps_on[current_workspace] = not gaps_on[current_workspace]

    if gaps_on[current_workspace] then -- Gaps are enabled on the current workspace
		hl.workspace_rule({ -- Remove gaps
			workspace = current_workspace,
			gaps_in = 0,
			gaps_out = 0,
			no_rounding = true,
		})
		hl.window_rule({ -- Set window opacity
			match = {
				workspace = current_workspace
			},
			opacity = ("1.0 override 1.0 override"),
		})
	else -- Gaps are disabled on the current workspace
        hl.workspace_rule({ -- Add gaps
			workspace = current_workspace,
			gaps_in = hl.get_config("general.gaps_in"),
			gaps_out = hl.get_config("general.gaps_out"),
			no_rounding = false,
		})
		hl.window_rule({ -- Reset window opacity
			match = {
				workspace = current_workspace
			},
			opacity = ("" ..active_opacity.. " override " ..inactive_opacity.. " override"),
		})
	end
end

return {
    toggleGaps = toggleGaps
}