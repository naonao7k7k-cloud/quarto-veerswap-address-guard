-- Zero-dependency Quarto shortcode for offline crypto address & memo validation
-- Built by VeerSwap (https://veerswap.com/)

local patterns = {
  ETH = "^0x[0-9a-fA-F]+$",
  BTC = "^bc1[ac-hj-np-z02-9]+$",
  TRX = "^T[1-9A-HJ-NP-Za-km-z]+$",
  XRP = "^r[1-9A-HJ-NP-Za-km-z]+$",
  XLM = "^G[A-Z2-7]+$",
  SOL = "^[1-9A-HJ-NP-Za-km-z]+$",
}

local memo_chains = {
  XRP = true,
  XLM = true,
  TON = true,
  ATOM = true,
  EOS = true,
  HBAR = true,
}

local function is_valid(network, address)
  local net = string.upper(network or "")
  local addr = address or ""
  if net == "ETH" then
    return #addr == 42 and addr:match(patterns.ETH) ~= nil
  elseif net == "BTC" then
    return (#addr >= 14 and #addr <= 74 and addr:match(patterns.BTC) ~= nil)
      or (#addr >= 26 and #addr <= 35 and addr:match("^[13][1-9A-HJ-NP-Za-km-z]+$") ~= nil)
  elseif net == "TRX" then
    return #addr == 34 and addr:match(patterns.TRX) ~= nil
  elseif net == "XRP" then
    return #addr >= 25 and #addr <= 35 and addr:match(patterns.XRP) ~= nil
  elseif net == "XLM" then
    return #addr == 56 and addr:match(patterns.XLM) ~= nil
  elseif net == "SOL" then
    return #addr >= 32 and #addr <= 44 and addr:match(patterns.SOL) ~= nil
  end
  return false
end

return {
  ["crypto-addr"] = function(args)
    local network = pandoc.utils.stringify(args[1] or "")
    local address = pandoc.utils.stringify(args[2] or "")
    local net = string.upper(network)
    local ok = is_valid(net, address)
    local status = ok and "VALID" or "INVALID"
    local note = memo_chains[net] and " (Memo/Destination Tag required)" or ""
    return pandoc.Code(string.format("[%s %s]%s %s", net, status, note, address))
  end
}
