--- speed: ????
--- BUG: Can't get to work, just assign max number to all items...

---Length of data list.
local DATA_LEN = 0x8000 ---@type integer

---@param lhs integer[]
---@param begin integer
---@param middle integer
---@param last integer
---@param rhs integer[]
local function merge_pair(lhs, begin, middle, last, rhs)
    local i, j = 1, 1

    for k = begin, last do
        if i < middle and (j >= last or lhs[i] <= lhs[j]) then
            rhs[k] = lhs[i]
            i = i + 1
        else
            rhs[k] = lhs[j]
            j = j + 1
        end
    end
end

---@param lhs integer[]
---@param begin integer
---@param last integer
---@param rhs integer[]
local function split_merge(lhs, begin, last, rhs)
    if last - begin <= 1 then
        return
    end

    local middle = math.ceil((begin + last) / 2)

    split_merge(rhs, begin, middle, lhs)
    split_merge(rhs, middle, last, lhs)

    merge_pair(rhs, begin, middle, last, lhs)

    io.stdout:write(
        ("\027[2K󰒓 byte[0,len/2,len-1] == %d,%d,%d\n\027[A\r"):format(
            lhs[1],
            lhs[math.floor(DATA_LEN / 2)],
            lhs[DATA_LEN]
        )
    )
end

---@param lhs integer[]
---@param rhs integer[]
---@param n integer
local function merge_sort(lhs, rhs, n)
    split_merge(lhs, 1, n, rhs)
end

--- `main()` LARP
do
    local lhs = {} ---@type integer[]
    local rhs = {} ---@type integer[]
    for i = DATA_LEN, 1, -1 do
        lhs[DATA_LEN - i + 1] = i - 1
        rhs[DATA_LEN - i + 1] = i - 1
    end

    local start = os.clock()
    merge_sort(lhs, rhs, DATA_LEN)
    -- table.sort(lhs) -- <- an actual good sort
    local elapsed_ms = (os.clock() - start) * 1000.0 ---@type number

    print()
    print(string.format("Sorted %d items in %.2f ms", DATA_LEN, elapsed_ms))
end
