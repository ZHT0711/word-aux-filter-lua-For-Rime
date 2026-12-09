-- Run from the repository root with Lua 5.3+.
local filter = dofile("aux_word_filter.lua")

local function init(value)
   local config = {
      get_bool = function(_, key)
         assert(key == "word_filter/enable_word_filter")
         return value
      end,
      get_string = function() return nil end,
   }
   local env = { engine = { schema = { config = config } } }
   filter.init(env)
   return env
end

assert(init(nil).enable_word_filter == true)
assert(init(true).enable_word_filter == true)
local disabled = init(false)
assert(disabled.enable_word_filter == false)

-- A disabled filter passes the same candidates through in the original order,
-- without consulting the active composition or constructing a new candidate.
local candidates, output = { {}, {} }, {}
local input = { iter = function()
   local i = 0
   return function() i = i + 1; return candidates[i] end
end }
function yield(candidate) output[#output + 1] = candidate end
filter.func(input, disabled)
assert(#output == #candidates and output[1] == candidates[1] and output[2] == candidates[2])
print("filter_config: ok")
