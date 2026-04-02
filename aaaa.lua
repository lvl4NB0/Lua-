local apps = {
    { name = "メモ帳", cmd = "notepad.exe" },
    { name = "電卓", cmd = "calc.exe" }
}

for i, app in ipairs(apps) do
    print(i .. ": " .. app.name)
end
print("0: 終了")

io.write("> ")
local choice = tonumber(io.read())

if choice and choice > 0 and apps[choice] then
    os.execute(apps[choice].cmd)
end