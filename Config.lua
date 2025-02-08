Config = {}

Config.CustomCommand = {
    ['command'] = 'openscoreboard', -- Command to open the scoreboard
    ['keybind'] = 'F10' -- Key to open the scoreboard
}

Config.Jobs = { -- Here you can add the job counts you want to display on the scoreboard.
    {label = '👮 Police', job = 'police', color = 'blue'}, -- You can use any color format: name, hex, or RGB.
    {label = '🚕 Taxi', job = 'taxi', color = 'yellow'},
    {label = '🚑 EMS', job = 'ambulance', color = '#FF0000'},
    {label = '🔧 Mechanic', job = 'mechanic', color = 'orange'},
    {label = '🔧 Benny\'s', job = 'bennys', color = 'red'},
    {label = '🟡 Security', job = 'prosegur', color = 'yellow'},
    {label = '⚫ FBI', job = 'fbi', color = 'black'},
    {label = '🟢 Military', job = 'militar', color = 'green'}
}

Config.Robos = { -- Here you can add the robberies you want to display on the scoreboard.
    {label = 'Jewelry Store', job = 'prosegur', required = 4},  -- You can set a minimum job count requirement for availability.
    {label = 'Humane Labs', job = 'militar', required = 6}, 
    {label = 'Ammunation GC', job = 'police', required = 2}, -- Example: The robbery is only possible if there are 2 or more "police".
    {label = 'Chicken Factory', job = 'fbi', required = 6},
    {label = 'Fleeca City Hall', job = 'police', required = 6},
    {label = 'Fleeca Life', job = 'prosegur', required = 6},
    {label = 'Life Invader', job = 'prosegur', required = 6},
    {label = 'Maze Bank Stadium', job = 'police', required = 6},
}
