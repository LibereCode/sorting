--- speed: ~8040 ms

---Length of data list.
local DATA_LEN = 0x8000 ---@type integer

--- Will sort the list `data` with another shitty ass algorithm *select-sort*.
---
--- During each iteration, check if the current item is smaller than the `data[n]`,
--- and if so will update n to current index.
--- Will decrease the inner start-index by one of each outer iteration.
---
--- All cases are worst case, but at least it has few swaps
--- (and therefor faster than bubble-sort's worst case)
---@param data integer[] numbers to be sorted
local function select_sort(data)
    local len = DATA_LEN
    for i = 1, len do
        local n = len
        for j = i, len - 1 do
            if data[j] < data[n] then
                n = j
            end
        end
        data[i], data[n] = data[n], data[i]
        io.stdout:write(
            ("\027[2K󰒓 byte[0,len/2,len-1] == %d,%d,%d\n\027[A\r"):format(
                data[1],
                data[math.floor(len / 2)],
                data[len]
            )
        )
    end
    print()
end

--- `main()` LARP
do
    local data = {} ---@type integer[]
    for i = DATA_LEN, 1, -1 do
        data[DATA_LEN - i + 1] = i - 1
    end

    local start = os.clock()
    select_sort(data)
    -- table.sort(data) -- <- an actual good sort
    local elapsed_ms = (os.clock() - start) * 1000.0 ---@type number

    print(string.format("Sorted %d items in %.2f ms", DATA_LEN, elapsed_ms))
end
