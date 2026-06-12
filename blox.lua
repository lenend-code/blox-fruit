-- تحميل مكتبة الواجهات Orion
local OrionLib = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()

-- إنشاء نافذة السكربت الرئيسية
local Window = OrionLib:MakeWindow({
    Name = "Legend Code Hub | Blox Fruits", 
    HidePremium = false, 
    SaveConfig = true, 
    ConfigFolder = "LegendCodeConfig"
})

-- 1. تبويب التلفيل والضرب (Main Farm)
local FarmTab = Window:MakeTab({
    Name = "Auto Farm",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

-- زر تفعيل الضرب التلقائي
FarmTab:AddToggle({
    Name = "Auto Farm Level (تفعيل التلفيل)",
    Default = false,
    Callback = function(Value)
        _G.AutoFarm = Value
        while _G.AutoFarm do
            task.wait(0.1)
            print("جاري التلفيل التلقائي...")
        end
    end    
})

-- 2. تبويب الفواكه (Fruits)
local FruitTab = Window:MakeTab({
    Name = "Fruits",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

-- زر جلب الفواكه المحذوفة في الأرض
FruitTab:AddButton({
    Name = "Teleport to Fruit (انتقال للفواكه)",
    Callback = function()
        local found = false
        for _, v in pairs(game.Workspace:GetChildren()) do
            if v:IsA("Tool") and string.find(v.Name, "Fruit") then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.Handle.CFrame
                found = true
                OrionLib:MakeNotification({
                    Name = "تم العثور على فاكهة!",
                    Content = "تم الانتقال إلى: " .. v.Name,
                    Time = 5
                })
            end
        end
        if not found then
            OrionLib:MakeNotification({
                Name = "عذرًا",
                Content = "لا توجد فواكه ساقطة في السيرفر حاليًا.",
                Time = 5
            })
        end
    end
})

-- تشغيل الواجهة
OrionLib:Init()
