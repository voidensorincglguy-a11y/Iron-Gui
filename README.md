# Iron-Gui
This Can be used for Cool things like scripts, Autofarms, And any gui hubs that needs so many toggles but Here is why it's good
- It's efficient
- It doesn't break
- You can place As many toggles as you wants
- many Features

And the functions Are
## IronGui.new
```lua
local window = IronGui.new({
  Name = "Iron Gui";
})
```
## window:CreateTab
```lua
local tab = window:CreateTab({
  Name = "Example";
})
```
## Tab:CreateToggle
```lua
tab:CreateToggle({
  Name = "Autofarm";
  callback = function(bool)
    print(bool)
  end;
})
```
## Tab:CreateTextBox
```lua
tab:CreateTextBox({
  Name = "Print"
  callback = function(textBox)
    print(textBox.Text)
  end
)}
```

That's is all, And I will continue keep improving my skills at scripting, Bug reports uhhh idk
