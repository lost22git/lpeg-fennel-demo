-- [nfnl] main.fnl
local lpeg = require("lpeg")
local P = lpeg.P
local S = lpeg.S
local R = lpeg.R
local C = lpeg.C
local Ct = lpeg.Ct
local Cg = lpeg.Cg
local space = S(" ")
local spaces = (space ^ 1)
local not_space = (1 - space)
local alphabet = R("az", "AZ")
local double_or_single_dash = (P("--") + P("-"))
local option_key = (double_or_single_dash * (alphabet ^ 1))
local not_space_nor_dash = (1 - (space + P("-")))
local option_value = (not_space_nor_dash * (not_space ^ 0))
local option = (C(option_key) * spaces * C(option_value))
local capture_values = lpeg.match((Ct((option * ((spaces * option) ^ 0))) * ( - P(1))), "--foo 1  --bar 2  -bar 3")
if capture_values then
  for _, v in ipairs(capture_values) do
    print(v)
  end
  return nil
else
  return print("!!! Can't match it !!!")
end
