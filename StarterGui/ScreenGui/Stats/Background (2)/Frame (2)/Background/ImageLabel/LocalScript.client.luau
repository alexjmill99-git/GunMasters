local player = game:GetService("Players").LocalPlayer

wait(5)

local userId = player.UserId

local content, isReady = game:GetService("Players"):GetUserThumbnailAsync(userId, Enum.ThumbnailType.AvatarBust, Enum.ThumbnailSize.Size420x420)

script.Parent.Image = content