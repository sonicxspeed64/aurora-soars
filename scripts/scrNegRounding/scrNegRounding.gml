//ceil and floor
//positive numbers are unaffected
//negative number rounding is different

function nceil(argument0)
{
if argument0 < 0
return floor(argument0)

return ceil(argument0)
}

function nfloor(argument0)
{
if argument0 < 0
return ceil(argument0)

return floor(argument0)
}