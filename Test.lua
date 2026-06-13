local part = script.Parent

part.Touched:Connect(function(hit)
    local character = hit.Parent
    local hrp = character and character:FindFirstChild("HumanoidRootPart")

    if hrp then
        local direction = (hrp.Position - part.Position).Unit

        local attachment = Instance.new("Attachment")
        attachment.Parent = hrp

        local force = Instance.new("LinearVelocity")
        force.Attachment0 = attachment
        force.VectorVelocity = direction * 50 + Vector3.new(0, 25, 0)
        force.MaxForce = math.huge
        force.Parent = hrp

        task.delay(0.2, function()
            force:Destroy()
            attachment:Destroy()
        end)
    end
end)
