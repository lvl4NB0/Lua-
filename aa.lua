-- comment
--[[
    multi line comment
]]

print("Hello World");

io.write("Hello World\n");

local x = io.read("*n");
local y = io.read("*n");
local s = "string";
print("string = " .. s);
print("x = " .. x);
print("y = " .. y);
print(string.format("x = %05d, y = %05d", x, y));

if x > y then
    print("x is greater than y");
elseif x < y then
    print("x is less than y");
else
    print("x is equal to y");
end