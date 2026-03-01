-- Universal Explode Hub for Delta Executor (Mobile/PC) - Working March 2026
-- Features: GUI (Rayfield), Explode All, Nearest, Loop Toggle, Sliders for customization
-- Spam high-power explosions on players - Visual ragdoll/fling (client-side grief)
-- Host on Pastebin/GitHub, then loadstring(game:HttpGet("YOUR_RAW_URL"))()

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({
   Name = "💥 Explode Hub 💥",
   LoadingTitle = "Injecting Explosions...",
   LoadingSubtitle = "by Grok | Delta Compatible",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "ExplodeHub",
      FileName = "ExplodeConfig"
   },
   Discord = {
      Enabled = false
   },
   KeySystem = false
})

local Tab = Window:CreateTab("Explosions", 4483362458) -- Icon ID
local Section = Tab:CreateSection("💣 Main Controls")

-- Defaults
getgenv().ExplodeLoop = false
getgenv().BlastRadius = 100
getgenv().BlastPressure = 500000
getgenv().SpamAmount = 10 -- Explosions per target per tick

-- Get nearest player function
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local function getNearestPlayer()
   local char = LocalPlayer.Character
   if not char or not char:FindFirstChild("HumanoidRootPart") then return nil end
   local myPos = char.HumanoidRootPart.Position
   local closest, dist = nil, math.huge
   for _, plr in pairs(Players:GetPlayers()) do
      if plr \~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
         local d = (plr.Character.HumanoidRootPart.Position - myPos).Magnitude
         if d < dist then dist = d; closest = plr end
      end
   end
   return closest
end

-- Core explode function
local function explodeTarget(target)
   if not target or not target.Character or not target.Character:FindFirstChild("HumanoidRootPart") then return end
   local pos = target.Character.HumanoidRootPart.Position
   for i = 1, getgenv().SpamAmount do
      local explosion = Instance.new("Explosion")
      explosion.Position = pos + Vector3.new(math.random(-3,3), math.random(-1,3), math.random(-3,3))
      explosion.BlastRadius = getgenv().BlastRadius
      explosion.BlastPressure = getgenv().BlastPressure
      explosion.Parent = workspace
   end
end

-- GUI Elements
Tab:CreateToggle({
   Name = "🔄 Explode Loop (All Players)",
   CurrentValue = false,
   Callback = function(Value)
      getgenv().ExplodeLoop = Value
   end
})

Tab:CreateButton({
   Name = "💥 Explode All Players (Once)",
   Callback = function()
      for _, plr in pairs(Players:GetPlayers()) do
         if plr \~= LocalPlayer then explodeTarget(plr) end
      end
      Rayfield:Notify({Title = "Explode Hub", Content = "💥 Exploded all players!", Duration = 3})
   end
})

Tab:CreateButton({
   Name = "🎯 Explode Nearest Player",
   Callback = function()
      local nearest = getNearestPlayer()
      if nearest then
         explodeTarget(nearest)
         Rayfield:Notify({Title = "Explode Hub", Content = "💥 Exploded " .. nearest.Name .. "!", Duration = 3})
      else
         Rayfield:Notify({Title = "Explode Hub", Content = "No nearby players!", Duration = 3})
      end
   end
})

Tab:CreateSlider({
   Name = "📏 Blast Radius",
   Range = {50, 500},
   Increment = 25,
   CurrentValue = 100,
   Callback = function(Value)
      getgenv().BlastRadius = Value
   end
})

Tab:CreateSlider({
   Name = "💪 Blast Pressure",
   Range = {100000, 1000000},
   Increment = 100000,
   CurrentValue = 500000,
   Callback = function(Value)
      getgenv().BlastPressure = Value
   end
})

Tab:CreateSlider({
   Name = "🔥 Spam Amount (per target)",
   Range = {5, 50},
   Increment = 5,
   CurrentValue = 10,
   Callback = function(Value)
      getgenv().SpamAmount = Value
   end
})

-- Main Loop
spawn(function()
   while true do
      wait(0.3) -- Safe rate (adjust if needed, lower = more spam but riskier)
      if getgenv().ExplodeLoop then
         for _, plr in pairs(Players:GetPlayers()) do
            if plr \~= LocalPlayer then
               explodeTarget(plr)
            end
         end
      end
   end
end)

Tab:CreateSection("✨ Tips")
Tab:CreateParagraph({
   Title = "Why This Works",
   Content = "• Client-side explosions ragdoll/fling players visually\n• High spam + values = max chaos\n• Works in most PvP/FFA games (Arsenal, BedWars, etc.)\n• Toggle loop for non-stop grief\n• Mobile-friendly (Delta optimized)"
})

Rayfield:Notify({
   Title = "Explode Hub Loaded!",
   Content = "💥 Ready to boom! GUI top-left.",
   Duration = 4,
   Image = 4483362458
})
