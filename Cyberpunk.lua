local scripts = {
    "https://raw.githubusercontent.com/NMCJSSB2/114514/refs/heads/main/%E6%96%AF%E5%AE%89%E5%A8%81%E6%96%AF%E5%9D%A6%E6%AE%8B%E5%BD%B1",
    "https://raw.githubusercontent.com/NMCJSSB2/114514/refs/heads/main/%E6%96%AF%E5%AE%89%E5%A8%81%E6%96%AF%E5%9D%A6%E6%A8%A1%E5%9E%8B",
    "https://raw.githubusercontent.com/NMCJSSB2/114514/refs/heads/main/%E6%96%AF%E5%AE%89%E5%A8%81%E6%96%AF%E5%9D%A6%E8%83%BD%E9%87%8F%E6%9D%A1",
    "https://raw.githubusercontent.com/NMCJSSB2/114514/refs/heads/main/%E6%96%AF%E5%AE%89%E5%A8%81%E6%96%AF%E5%9D%A6%E5%90%AF%E7%94%A8%E5%8A%A8%E7%94%BB",
    "https://raw.githubusercontent.com/NMCJSSB2/114514/refs/heads/main/%E6%96%AF%E5%AE%89%E5%A8%81%E6%96%AF%E5%9D%A6%E6%8C%89%E9%92%AE"
}

for _, url in ipairs(scripts) do
    task.spawn(function()
        pcall(function()
            loadstring(game:HttpGet(url, true))()
        end)
    end)
end
