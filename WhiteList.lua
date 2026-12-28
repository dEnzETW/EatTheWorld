--[[
    Eat The World - Remote Whitelist
    Username matching uses LocalPlayer.Name, not DisplayName.
    This is client-side filtering; it is not tamper-proof.
]]

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = Players.LocalPlayer

local WhitelistedUsers = {
    "hanssaputra15",
    "L0rdDarkShad0w",
    "chibhothax",
    "kkiktto",
    "Mount2702Blanc",
    "ibrak4dabra",
    "chimicaramel",
    "miskalagi",
    "mPhsBgsd",
    "Carlydemul",
    "ChickenMcNuggetsBG",
    "orewaoreda9",
    "bubbleblob1926",
    "XxMystic_ShowxX",
    "yakitoritakoyaki319",
    "Nervozka163",
    "Xiao_raa0",
    "nrkb99",
    "tkz_ht",
    "mummy77776",
    "TOBI03310",
    "ZloyIzumrudikYT",
    "Papaangs",
    "bbomibbomiya",
    "Guru_Shaoilin",
    "Ohsyel",
    "Syunako52",
    "ratalos_0",
    "liliS2ilil"
}

local function notify(title, message, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title,
            Text = message,
            Duration = duration or 5
        })
    end)
end

if not LocalPlayer then
    warn("[Eat The World] Whitelist check failed: LocalPlayer unavailable.")
    return false
end

if not table.find(WhitelistedUsers, LocalPlayer.Name) then
    notify("Eat The World", "ACCESS DENIED - Username tidak terdaftar.", 5)
    warn("[Eat The World] ACCESS DENIED: " .. LocalPlayer.Name)
    return false
end

-- Notifikasi akses berhasil ditangani oleh script utama agar tidak muncul dua kali.
return true
