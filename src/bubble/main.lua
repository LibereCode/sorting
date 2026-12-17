--- speed: ~8040 ms

---Length of data list.
local DATA_LEN = 0x8000 ---@type integer

---Will sort the list `data` with the shitty ass algorithm *bubble-sort*.
---
---During each iteration, swap with next item if that item is smaller.
---Will first iterate over all items,
---then it will only iterate until the last known unsorted.
---Either way: 🫧 sort
---@param data integer[] numbers to be sorted
local function bubble_sort(data)
    local len = DATA_LEN
    local n = len ---@type integer
    local new_n ---@type integer

    while n > 1 do
        new_n = 1
        for i = 1, n - 1 do
            if data[i] > data[i + 1] then
                data[i], data[i + 1] = data[i + 1], data[i]

                new_n = i + 1
            end
        end
        n = new_n
        io.stdout:write(
            string.format(
                "\027[2K󰒓 byte[0,len/2,len-1] == %d,%d,%d\n\027[A\r",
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
    bubble_sort(data)
    -- table.sort(data) -- <- an actual good sort
    local elapsed_ms = (os.clock() - start) * 1000.0 ---@type number

    print(string.format("Sorted %d items in %.2f ms", DATA_LEN, elapsed_ms))
end
