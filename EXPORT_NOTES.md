# Export notes

Scripts exported from Gun Masters. Folders follow the Studio Explorer. `.server.luau` is a Script, `.client.luau` a LocalScript, `.luau` a ModuleScript, and `init.*.luau` is a script that has other scripts inside it.

## Disabled in Studio

- ServerScriptService/LoadWeapons.server.luau
- ServerScriptService/SMG.server.luau
- ReplicatedStorage/Blue Fish/Head/Stats.server.luau
- ReplicatedFirst/CloneIntro/Intro/Frame/Cameras.client.luau
- ReplicatedFirst/CloneIntro/Intro/Frame/LocalScript.client.luau
- StarterGui/ScreenGui/Shop/GunFrame/Details/ViewGun/SpinScript.client.luau
- ServerScriptService/Test.server.luau
- ServerStorage/UseLater (USE THIS)/Script.server.luau
- ServerStorage/UseLater (USE THIS)/Shooting.client.luau

Disabled copies of duplicated scripts are marked "(disabled)" below.

## Duplicate scripts

The place holds 782 scripts. Copies that are the same code apart from literal values (text, numbers, true/false), comments or whitespace were exported once: 204 files in total.

Each section names an exported file, lists every Studio location it stands for, and shows the lines that differ in the other versions (`-` is the exported file, `+` is that version). `[2]` marks the second sibling with the same name.

### ReplicatedFirst/CloneIntro/Intro/Frame/Play/BGGradient/UIGradient/LocalScript.client.luau

2 scripts in Studio. Exported from `ReplicatedFirst.CloneIntro.Intro.Frame.Play.BGGradient.UIGradient.LocalScript`.

Identical to the file:

- `ReplicatedFirst.CloneIntro.Intro.Frame.Play.BGGradient.UIGradient.LocalScript` (disabled)
- `ReplicatedFirst.CloneIntro.Intro.Frame.Play.DarkGradient.UIGradient.LocalScript` (disabled)

### StarterGui/Monetization/Monetizations/Cash/Values/Frame1/TextButton/LocalScript.client.luau

6 scripts in Studio. Exported from `StarterGui.Monetization.Monetizations.Cash.Values.Frame1.TextButton.LocalScript`.

Identical to the file:

- `StarterGui.Monetization.Monetizations.Cash.Values.Frame1.TextButton.LocalScript`

#### Version 1

- `StarterGui.Monetization.Monetizations.Cash.Values.Frame2.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 869329062
+local productID = 869329801
````

#### Version 2

- `StarterGui.Monetization.Monetizations.Cash.Values.Frame3.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 869329062
+local productID = 869330219
````

#### Version 3

- `StarterGui.Monetization.Monetizations.Cash.Values.Frame4.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 869329062
+local productID = 869331566
````

#### Version 4

- `StarterGui.Monetization.Monetizations.Cash.Values.Frame5.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 869329062
+local productID = 869332130
````

#### Version 5

- `StarterGui.Monetization.Monetizations.Cash.Values.Frame6.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 869329062
+local productID = 869332625
````

### StarterGui/Monetization/Monetizations/Gamepass/Values/Frame/ImageButton/LocalScript.client.luau

8 scripts in Studio. Exported from `StarterGui.Monetization.Monetizations.Gamepass.Values.Frame.ImageButton.LocalScript`.

Identical to the file:

- `StarterGui.Monetization.Monetizations.Gamepass.Values.Frame.ImageButton.LocalScript`

#### Version 1

- `StarterGui.Monetization.Monetizations.Pets.Values.Frame.ImageButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462188
+local productID = 7949195
````

#### Version 2

- `StarterGui.Monetization.Monetizations.Gamepass.Values.Frame [2].ImageButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462188
+local productID = 7462213
````

#### Version 3

- `StarterGui.Monetization.Monetizations.Gamepass.Values.Frame [4].ImageButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462188
+local productID = 7462221
````

#### Version 4

- `StarterGui.Monetization.Monetizations.Gamepass.Values.Frame [5].ImageButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462188
+local productID = 7462238
````

#### Version 5

- `StarterGui.Monetization.Monetizations.Gamepass.Values.Frame [6].ImageButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462188
+local productID = 7462166
````

#### Version 6

- `StarterGui.Monetization.Monetizations.Gamepass.Values.Frame [7].ImageButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462188
+local productID = 7462217
````

#### Version 7

- `StarterGui.Monetization.Monetizations.Pets.Values.Frame [2].ImageButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462188
+local productID = 7750411
````

### StarterGui/PetGui/Dominus/Frame/Background/Pet2/P1/LocalScript.client.luau

15 scripts in Studio. Exported from `StarterGui.PetGui.Dominus.Frame.Background.Pet2.P1.LocalScript`.

Identical to the file:

- `StarterGui.PetGui.Dominus.Frame.Background.Pet2.P1.LocalScript`
- `StarterGui.PetGui.Dominus.Frame.Background.Pet3.P1.LocalScript`
- `StarterGui.PetGui.Dominus.Frame.Background.Pet4.P1.LocalScript`
- `StarterGui.PetGui.Dominus.Frame.Background.Pet5.P1.LocalScript`
- `StarterGui.PetGui.Dominus.Frame.Background.Pet6.P1.LocalScript`
- `StarterGui.PetGui.Mammal.Frame.Background.Pet2.P1.LocalScript`
- `StarterGui.PetGui.Mammal.Frame.Background.Pet3.P1.LocalScript`
- `StarterGui.PetGui.Mammal.Frame.Background.Pet4.P1.LocalScript`
- `StarterGui.PetGui.Mammal.Frame.Background.Pet5.P1.LocalScript`
- `StarterGui.PetGui.Mammal.Frame.Background.Pet6.P1.LocalScript`
- `StarterGui.PetGui.Ocean.Frame.Background.Pet4.P1.LocalScript`
- `StarterGui.PetGui.Ocean.Frame.Background.Pet5.P1.LocalScript`
- `StarterGui.PetGui.Ocean.Frame.Background.Pet6.P1.LocalScript`

#### Version 1

- `StarterGui.PetGui.Mammal.Frame.Background.Pet1.P1.LocalScript`

````diff
@@ line 12 @@
-script.Parent:WaitForChild("Camera").CFrame = CFrame.new(Vector3.new(PetPos.X, PetPos.Y, PetPos.Z - GUIPet.Head.Size.X - 1.25), PetPos)
@@ line 14 @@
-
+script.Parent:WaitForChild("Camera").CFrame = CFrame.new(Vector3.new(PetPos.X, PetPos.Y, PetPos.Z - GUIPet.Head.Size.X - 1.25), PetPos)
````

#### Version 2

- `StarterGui.ScreenGui.DemonPet.Background [3].Pet1.P1.LocalScript`

````diff
@@ line 12 @@
-script.Parent:WaitForChild("Camera").CFrame = CFrame.new(Vector3.new(PetPos.X, PetPos.Y, PetPos.Z - GUIPet.Head.Size.X - 1.25), PetPos)
+script.Parent:WaitForChild("Camera").CFrame = CFrame.new(Vector3.new(PetPos.X, PetPos.Y, PetPos.Z - GUIPet.Head.Size.X - 1.6), PetPos)
````

### StarterGui/PetGui/Dominus/Frame/Background/Pet6/ImageLabel/LocalScript.client.luau

3 scripts in Studio. Exported from `StarterGui.PetGui.Dominus.Frame.Background.Pet6.ImageLabel.LocalScript`.

Identical to the file:

- `StarterGui.PetGui.Dominus.Frame.Background.Pet6.ImageLabel.LocalScript`
- `StarterGui.PetGui.Mammal.Frame.Background.Pet6.ImageLabel.LocalScript`
- `StarterGui.PetGui.Ocean.Frame.Background.Pet6.ImageLabel.LocalScript`

### StarterGui/PetGui/Dominus/Frame/Computer/TextButton/LocalScript.client.luau

3 scripts in Studio. Exported from `StarterGui.PetGui.Dominus.Frame.Computer.TextButton.LocalScript`.

Identical to the file:

- `StarterGui.PetGui.Dominus.Frame.Computer.TextButton.LocalScript`
- `StarterGui.PetGui.Mammal.Frame.Computer.TextButton.LocalScript`
- `StarterGui.PetGui.Ocean.Frame.Computer.TextButton.LocalScript`

### StarterGui/PetGui/Dominus/Frame/LocalScript.client.luau

3 scripts in Studio. Exported from `StarterGui.PetGui.Dominus.Frame.LocalScript`.

Identical to the file:

- `StarterGui.PetGui.Dominus.Frame.LocalScript`
- `StarterGui.PetGui.Mammal.Frame.LocalScript`
- `StarterGui.PetGui.Ocean.Frame.LocalScript`

### StarterGui/PetGui/Dominus/Frame/Phone/ImageButton/LocalScript.client.luau

3 scripts in Studio. Exported from `StarterGui.PetGui.Dominus.Frame.Phone.ImageButton.LocalScript`.

Identical to the file:

- `StarterGui.PetGui.Dominus.Frame.Phone.ImageButton.LocalScript`
- `StarterGui.PetGui.Mammal.Frame.Phone.ImageButton.LocalScript`
- `StarterGui.PetGui.Ocean.Frame.Phone.ImageButton.LocalScript`

### StarterGui/PetGui/Ocean/Frame/Background/Pet1/P1/LocalScript.client.luau

2 scripts in Studio. Exported from `StarterGui.PetGui.Ocean.Frame.Background.Pet1.P1.LocalScript`.

Identical to the file:

- `StarterGui.PetGui.Ocean.Frame.Background.Pet1.P1.LocalScript`

#### Version 1

- `StarterGui.PetGui.Ocean.Frame.Background.Pet2.P1.LocalScript`

````diff
@@ line 13 @@
---script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,0))
-
-
@@ line 18 @@
---Camera.CFrame = CFrame.new(Vector3.new(PetPos.X, PetPos.Y, PetPos.Z+GUIPet.PrimaryPart.Size.X+3), PetPos)
````

### StarterGui/ScreenGui/Full/Exit/TextButton/LocalScript.client.luau

8 scripts in Studio. Exported from `StarterGui.ScreenGui.Full.Exit.TextButton.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Full.Exit.TextButton.LocalScript`
- `Teams.WepSelect.Heavy.TextButton.LocalScript`
- `Teams.WepSelect.Pistol.TextButton.LocalScript`
- `Teams.WepSelect.Rifle.TextButton.LocalScript`
- `Teams.WepSelect.Shotgun.TextButton.LocalScript`
- `Teams.WepSelect.SMG.TextButton.LocalScript`
- `Teams.WepSelect.Sniper.TextButton.LocalScript`

#### Version 1

- `StarterGui.ScreenGui.Shop.Exit.TextButton.LocalScript`

````diff
@@ line 6 @@
-	script.Parent.Parent.Size = UDim2.new(0.12, 0, 0.167, 0)
+	script.Parent.Parent.Size = UDim2.new(0.071, 0, 0.105, 0)
@@ line 10 @@
-	script.Parent.Parent.Size = UDim2.new(0.113, 0, 0.159, 0)
+	script.Parent.Parent.Size = UDim2.new(0.065, 0, 0.092, 0)
````

### StarterGui/ScreenGui/Pets/Shop/AddGP/ImageButton/LocalScript.client.luau

2 scripts in Studio. Exported from `StarterGui.ScreenGui.Pets.Shop.AddGP.ImageButton.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Pets.Shop.AddGP.ImageButton.LocalScript`

#### Version 1

- `StarterGui.ScreenGui.Pets.Shop.AddSlots.ImageButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7750411
-
+local productID = 7949195
````

### StarterGui/ScreenGui/Quests/Exit/TextButton/LocalScript.client.luau

4 scripts in Studio. Exported from `StarterGui.ScreenGui.Quests.Exit.TextButton.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Quests.Exit.TextButton.LocalScript`
- `StarterGui.ScreenGui.Robux.Exit.TextButton.LocalScript`
- `StarterGui.ScreenGui.Settings.Exit.TextButton.LocalScript`
- `StarterGui.ScreenGui.Stats.Exit.TextButton.LocalScript`

### StarterGui/ScreenGui/Robux/Body Armor/TextButton/LocalScript.client.luau

2 scripts in Studio. Exported from `StarterGui.ScreenGui.Robux.Body Armor.TextButton.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Robux.Body Armor.TextButton.LocalScript`
- `StarterGui.ScreenGui.Shop.Body Armor.TextButton.LocalScript`

### StarterGui/ScreenGui/Robux/BoostFrame/Damage/TextButton/LocalScript.client.luau

12 scripts in Studio. Exported from `StarterGui.ScreenGui.Robux.BoostFrame.Damage.TextButton.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Robux.BoostFrame.Damage.TextButton.LocalScript`

#### Version 1

- `StarterGui.ScreenGui.Robux.BoostFrame.Health.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 945810610
+local productID = 945810535
````

#### Version 2

- `StarterGui.ScreenGui.Robux.BoostFrame.Money.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 945810610
+local productID = 945810497
````

#### Version 3

- `StarterGui.ScreenGui.Robux.BoostFrame.Sell.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 945810610
+local productID = 945810334
````

#### Version 4

- `StarterGui.ScreenGui.Robux.BoostFrame.Damage.TextButton [2].LocalScript`

````diff
@@ line 6 @@
-local productID = 945810610
+local productID = 945810623
````

#### Version 5

- `StarterGui.ScreenGui.Robux.BoostFrame.Damage.TextButton [3].LocalScript`

````diff
@@ line 6 @@
-local productID = 945810610
+local productID = 945810635
````

#### Version 6

- `StarterGui.ScreenGui.Robux.BoostFrame.Health.TextButton [2].LocalScript`

````diff
@@ line 6 @@
-local productID = 945810610
+local productID = 945810549
````

#### Version 7

- `StarterGui.ScreenGui.Robux.BoostFrame.Health.TextButton [3].LocalScript`

````diff
@@ line 6 @@
-local productID = 945810610
+local productID = 945810562
````

#### Version 8

- `StarterGui.ScreenGui.Robux.BoostFrame.Money.TextButton [2].LocalScript`

````diff
@@ line 6 @@
-local productID = 945810610
+local productID = 945810507
````

#### Version 9

- `StarterGui.ScreenGui.Robux.BoostFrame.Money.TextButton [3].LocalScript`

````diff
@@ line 6 @@
-local productID = 945810610
+local productID = 945810522
````

#### Version 10

- `StarterGui.ScreenGui.Robux.BoostFrame.Sell.TextButton [2].LocalScript`

````diff
@@ line 6 @@
-local productID = 945810610
+local productID = 945810353
````

#### Version 11

- `StarterGui.ScreenGui.Robux.BoostFrame.Sell.TextButton [3].LocalScript`

````diff
@@ line 6 @@
-local productID = 945810610
+local productID = 945810406
````

### StarterGui/ScreenGui/Robux/GamepassFrame/Frame1/TextButton/LocalScript.client.luau

10 scripts in Studio. Exported from `StarterGui.ScreenGui.Robux.GamepassFrame.Frame1.TextButton.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Robux.GamepassFrame.Frame1.TextButton.LocalScript`

#### Version 1

- `StarterGui.ScreenGui.Robux.GamepassFrame.Frame2.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462213
+local productID = 7462217
````

#### Version 2

- `StarterGui.ScreenGui.Robux.GamepassFrame.Frame3.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462213
+local productID = 7462221
````

#### Version 3

- `StarterGui.ScreenGui.Robux.GamepassFrame.Frame4.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462213
+local productID = 7462166
````

#### Version 4

- `StarterGui.ScreenGui.Robux.GamepassFrame.Frame5.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462213
+local productID = 7462188
````

#### Version 5

- `StarterGui.ScreenGui.Robux.GamepassFrame.Frame6.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462213
+local productID = 7462235
````

#### Version 6

- `StarterGui.ScreenGui.Robux.GamepassFrame.Frame7.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462213
+local productID = 7462238
````

#### Version 7

- `StarterGui.ScreenGui.Robux.GamepassFrame.Frame8.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462213
+local productID = 7462241
````

#### Version 8

- `StarterGui.ScreenGui.Robux.GamepassFrame.Frame9.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462213
+local productID = 7750411
````

#### Version 9

- `StarterGui.ScreenGui.Robux.GamepassFrame.Frame10.TextButton.LocalScript`

````diff
@@ line 6 @@
-local productID = 7462213
+local productID = 7949195
````

### StarterGui/ScreenGui/Robux/GemFrame/Frame2/TextButton/LocalScript.client.luau

16 scripts in Studio. Exported from `StarterGui.ScreenGui.Robux.GemFrame.Frame2.TextButton.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Robux.GemFrame.Frame2.TextButton.LocalScript`
- `StarterGui.Monetization.Monetizations.Pets.Values [2].Frame2.TextButton.LocalScript`

#### Version 1

- `StarterGui.ScreenGui.Robux.CashFrame.Frame1.TextButton.LocalScript`

````diff
@@ line 7 @@
-local productID = 869387550
+local productID = 869329062
````

#### Version 2

- `StarterGui.ScreenGui.Robux.CashFrame.Frame2.TextButton.LocalScript`

````diff
@@ line 7 @@
-local productID = 869387550
+local productID = 869329801
````

#### Version 3

- `StarterGui.ScreenGui.Robux.CashFrame.Frame3.TextButton.LocalScript`

````diff
@@ line 7 @@
-local productID = 869387550
+local productID = 869330219
````

#### Version 4

- `StarterGui.ScreenGui.Robux.CashFrame.Frame4.TextButton.LocalScript`

````diff
@@ line 7 @@
-local productID = 869387550
+local productID = 869331566
````

#### Version 5

- `StarterGui.ScreenGui.Robux.CashFrame.Frame5.TextButton.LocalScript`

````diff
@@ line 7 @@
-local productID = 869387550
+local productID = 869332130
````

#### Version 6

- `StarterGui.ScreenGui.Robux.CashFrame.Frame6.TextButton.LocalScript`

````diff
@@ line 7 @@
-local productID = 869387550
+local productID = 869332625
````

#### Version 7

- `StarterGui.ScreenGui.Robux.GemFrame.Frame1.TextButton.LocalScript`

````diff
@@ line 7 @@
-local productID = 869387550
+local productID = 869386401
````

#### Version 8

- `StarterGui.ScreenGui.Robux.GemFrame.Frame3.TextButton.LocalScript`
- `StarterGui.Monetization.Monetizations.Pets.Values [2].Frame3.TextButton.LocalScript`

````diff
@@ line 7 @@
-local productID = 869387550
+local productID = 869387803
````

#### Version 9

- `StarterGui.ScreenGui.Robux.GemFrame.Frame4.TextButton.LocalScript`
- `StarterGui.Monetization.Monetizations.Pets.Values [2].Frame4.TextButton.LocalScript`

````diff
@@ line 7 @@
-local productID = 869387550
+local productID = 869388276
````

#### Version 10

- `StarterGui.ScreenGui.Robux.GemFrame.Frame5.TextButton.LocalScript`
- `StarterGui.Monetization.Monetizations.Pets.Values [2].Frame5.TextButton.LocalScript`

````diff
@@ line 7 @@
-local productID = 869387550
+local productID = 869388499
````

#### Version 11

- `StarterGui.ScreenGui.Robux.GemFrame.Frame6.TextButton.LocalScript`

````diff
@@ line 7 @@
-local productID = 869387550
+local productID = 869388750
````

### StarterGui/ScreenGui/Shop/ArmorFrame/Details/Purchase/TextButton/LocalScript.client.luau

2 scripts in Studio. Exported from `StarterGui.ScreenGui.Shop.ArmorFrame.Details.Purchase.TextButton.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Shop.ArmorFrame.Details.Purchase.TextButton.LocalScript`

#### Version 1

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Details.Purchase.TextButton.LocalScript`

````diff
@@ line 5 @@
-local remote = game:GetService("ReplicatedStorage"):WaitForChild("PurchaseArmorRemote")
-local unlockRemote = game:GetService("ReplicatedStorage"):WaitForChild("UnlockNextArmor")
+local remote = game:GetService("ReplicatedStorage"):WaitForChild("PurchasePrecisionRemote")
+local unlockRemote = game:GetService("ReplicatedStorage"):WaitForChild("UnlockNextPrecision")
@@ line 25 @@
-		local owned = module.playerData["ArmorMenu"][value.Value]
+		local owned = module.playerData["PrecisionMenu"][value.Value]
@@ line 44 @@
-		if numb < 35 then
+		if numb < 41 then
````

### StarterGui/ScreenGui/Shop/ArmorFrame/Items/P1/Button/LocalScript.client.luau

74 scripts in Studio. Exported from `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P1.Button.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P1.Button.LocalScript`

#### Version 1

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P2.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade2"
+local Level = "Level 2"
````

#### Version 2

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P3.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade3"
+local Level = "Level 3"
````

#### Version 3

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P4.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade4"
+local Level = "Level 4"
````

#### Version 4

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P5.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade5"
+local Level = "Level 5"
````

#### Version 5

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P6.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade6"
+local Level = "Level 6"
````

#### Version 6

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P7.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade7"
+local Level = "Level 7"
````

#### Version 7

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P8.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade8"
+local Level = "Level 8"
````

#### Version 8

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P9.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade9"
+local Level = "Level 9"
````

#### Version 9

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P10.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade10"
+local Level = "Level 10"
````

#### Version 10

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P11.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade11"
+local Level = "Level 11"
````

#### Version 11

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P12.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade12"
+local Level = "Level 12"
````

#### Version 12

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P13.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade13"
+local Level = "Level 13"
````

#### Version 13

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P14.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade14"
+local Level = "Level 14"
````

#### Version 14

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P15.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade15"
+local Level = "Level 15"
````

#### Version 15

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P16.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade16"
+local Level = "Level 16"
````

#### Version 16

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P17.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade17"
+local Level = "Level 17"
````

#### Version 17

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P18.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade18"
+local Level = "Level 18"
````

#### Version 18

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P19.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade19"
+local Level = "Level 19"
````

#### Version 19

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P20.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade20"
+local Level = "Level 20"
````

#### Version 20

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P21.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade21"
+local Level = "Level 21"
````

#### Version 21

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P22.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade22"
+local Level = "Level 22"
````

#### Version 22

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P23.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade23"
+local Level = "Level 23"
````

#### Version 23

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P24.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade24"
+local Level = "Level 24"
````

#### Version 24

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P25.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade25"
+local Level = "Level 25"
````

#### Version 25

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P26.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade26"
+local Level = "Level 26"
````

#### Version 26

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P27.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade27"
+local Level = "Level 27"
````

#### Version 27

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P28.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade28"
+local Level = "Level 28"
````

#### Version 28

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P29.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade29"
+local Level = "Level 29"
````

#### Version 29

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P30.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade30"
+local Level = "Level 30"
````

#### Version 30

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P31.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade31"
+local Level = "Level 31"
````

#### Version 31

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P32.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade32"
+local Level = "Level 32"
````

#### Version 32

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P33.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade33"
+local Level = "Level 33"
````

#### Version 33

- `StarterGui.ScreenGui.Shop.ArmorFrame.Items.P34.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "ArmorUpgrade34"
+local Level = "Level 34"
````

#### Version 34

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P1.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
+local Value = "PrecisionUpgrade1"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 35

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P2.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade2"
+local Level = "Level 2"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 36

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P3.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade3"
+local Level = "Level 3"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 37

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P4.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade4"
+local Level = "Level 4"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 38

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P5.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade5"
+local Level = "Level 5"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 39

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P6.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade6"
+local Level = "Level 6"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 40

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P7.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade7"
+local Level = "Level 7"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 41

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P8.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade8"
+local Level = "Level 8"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 42

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P9.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade9"
+local Level = "Level 9"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 43

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P10.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade10"
+local Level = "Level 10"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 44

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P11.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade11"
+local Level = "Level 11"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 45

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P12.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade12"
+local Level = "Level 12"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 46

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P13.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade13"
+local Level = "Level 13"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 47

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P14.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade14"
+local Level = "Level 14"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 48

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P15.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade15"
+local Level = "Level 15"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 49

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P16.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade16"
+local Level = "Level 16"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 50

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P17.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade17"
+local Level = "Level 17"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 51

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P18.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade18"
+local Level = "Level 18"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 52

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P19.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade19"
+local Level = "Level 19"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 53

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P20.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade20"
+local Level = "Level 20"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 54

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P21.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade21"
+local Level = "Level 21"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 55

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P22.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade22"
+local Level = "Level 22"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 56

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P23.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade23"
+local Level = "Level 23"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 57

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P24.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade24"
+local Level = "Level 24"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 58

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P25.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade25"
+local Level = "Level 25"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 59

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P26.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade26"
+local Level = "Level 26"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 60

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P27.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade27"
+local Level = "Level 27"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 61

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P28.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade28"
+local Level = "Level 28"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 62

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P29.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade29"
+local Level = "Level 29"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 63

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P30.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade30"
+local Level = "Level 30"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 64

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P31.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade31"
+local Level = "Level 31"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 65

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P32.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade32"
+local Level = "Level 32"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 66

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P33.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade33"
+local Level = "Level 33"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 67

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P34.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade34"
+local Level = "Level 34"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 68

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P35.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade35"
+local Level = "Level 35"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 69

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P36.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade36"
+local Level = "Level 36"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 70

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P37.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade37"
+local Level = "Level 37"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 71

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P38.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade38"
+local Level = "Level 38"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 72

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P39.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade39"
+local Level = "Level 39"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

#### Version 73

- `StarterGui.ScreenGui.Shop.PrecisionFrame.Items.P40.Button.LocalScript`

````diff
@@ line 7 @@
-local Value = "ArmorUpgrade1"
-local Level = "Level 1"
+local Value = "PrecisionUpgrade40"
+local Level = "Level 40"
@@ line 27 @@
-local Precision = format(PrecisionBefore, 4).." Max HP"
+local Precision = format(PrecisionBefore, 4).." Max Precision"
@@ line 47 @@
-	local owned = module.playerData["ArmorMenu"][Value]
+	local owned = module.playerData["PrecisionMenu"][Value]
````

### StarterGui/ScreenGui/Shop/GunFrame/Pistols/P1/Button/LocalScript.client.luau

24 scripts in Studio. Exported from `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P1.Button.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P1.Button.LocalScript`

#### Version 1

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P2.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["Glock"]["Skin2"]
@@ line 12 @@
-local Name = "Desert Glock"
+local Name = "Candy Apple Glock"
@@ line 14 @@
-local Upgrade = "Skin1"
+local Upgrade = "Skin2"
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 2

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P3.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["Glock"]["Skin3"]
@@ line 12 @@
-local Name = "Desert Glock"
+local Name = "Digital Camo Glock"
@@ line 14 @@
-local Upgrade = "Skin1"
+local Upgrade = "Skin3"
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 3

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P4.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["Glock"]["Skin4"]
@@ line 12 @@
-local Name = "Desert Glock"
+local Name = "Graffiti Glock"
@@ line 14 @@
-local Upgrade = "Skin1"
+local Upgrade = "Skin4"
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 4

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P5.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["M1911"]["Base"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "M1911"
+local Gun = "M1911"
+local Upgrade = "Base"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.35)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 5

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P6.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["M1911"]["Skin1"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
+local Name = "Stinger M1911"
+local Gun = "M1911"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.35)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 6

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P7.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["M1911"]["Skin2"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "Mint M1911"
+local Gun = "M1911"
+local Upgrade = "Skin2"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.35)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 7

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P8.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["M1911"]["Skin3"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "Blue Camo M1911"
+local Gun = "M1911"
+local Upgrade = "Skin3"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.35)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 8

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P9.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["M1911"]["Skin4"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "Rainbow M1911"
+local Gun = "M1911"
+local Upgrade = "Skin4"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.35)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 9

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P10.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["357 Magnum"]["Base"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "357 Magnum"
+local Gun = "357 Magnum"
+local Upgrade = "Base"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 10

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P11.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["357 Magnum"]["Skin1"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
+local Name = "Western Magnum"
+local Gun = "357 Magnum"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 11

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P12.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["357 Magnum"]["Skin2"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "Ruby Magnum"
+local Gun = "357 Magnum"
+local Upgrade = "Skin2"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 12

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P13.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["357 Magnum"]["Skin3"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "Desert Camo Magnum"
+local Gun = "357 Magnum"
+local Upgrade = "Skin3"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 13

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P14.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["357 Magnum"]["Skin4"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "Snake Magnum"
+local Gun = "357 Magnum"
+local Upgrade = "Skin4"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 14

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P15.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["Tec-9"]["Base"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "Tec-9"
+local Gun = "Tec-9"
+local Upgrade = "Base"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 15

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P16.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["Tec-9"]["Skin1"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
+local Name = "Lightning Tec-9"
+local Gun = "Tec-9"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 16

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P17.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["Tec-9"]["Skin2"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "Lime Tec-9"
+local Gun = "Tec-9"
+local Upgrade = "Skin2"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 17

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P18.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["Tec-9"]["Skin3"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "Winter Camo Tec-9"
+local Gun = "Tec-9"
+local Upgrade = "Skin3"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 18

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P19.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["Tec-9"]["Skin4"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "Zig-Zag Tec-9"
+local Gun = "Tec-9"
+local Upgrade = "Skin4"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 19

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P20.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["Deagle"]["Base"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "Deagle"
+local Gun = "Deagle"
+local Upgrade = "Base"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 20

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P21.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["Deagle"]["Skin1"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
+local Name = "Tiger Deagle"
+local Gun = "Deagle"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 21

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P22.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["Deagle"]["Skin2"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "Sky-Forged Deagle"
+local Gun = "Deagle"
+local Upgrade = "Skin2"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 22

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P23.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["Deagle"]["Skin3"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "Urban Camo Deagle"
+local Gun = "Deagle"
+local Upgrade = "Skin3"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

#### Version 23

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P24.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Pistols"]["Glock"]["Skin1"]
+local GunStats = itemTable.items["Pistols"]["Deagle"]["Skin4"]
@@ line 12 @@
-local Name = "Desert Glock"
-local Gun = "Glock"
-local Upgrade = "Skin1"
+local Name = "Money-Maker Deagle"
+local Gun = "Deagle"
+local Upgrade = "Skin4"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,1.25)
+local offsetValue = Vector3.new(0,0,1.75)
@@ line 62 @@
-		details.Robux.Visible = false
+		details.Robux.Visible = true
````

### StarterGui/ScreenGui/Shop/GunFrame/Rifles/P1/Button/LocalScript.client.luau

100 scripts in Studio. Exported from `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P1.Button.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P1.Button.LocalScript`

#### Version 1

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P2.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["FAMAS"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
+local Name = "Citrus FAMAS"
@@ line 14 @@
-local Upgrade = "Base"
+local Upgrade = "Skin1"
````

#### Version 2

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P3.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["FAMAS"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
+local Name = "Forest FAMAS"
@@ line 14 @@
-local Upgrade = "Base"
+local Upgrade = "Skin2"
````

#### Version 3

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P4.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["FAMAS"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
+local Name = "Ocean Camo FAMAS"
@@ line 14 @@
-local Upgrade = "Base"
+local Upgrade = "Skin3"
````

#### Version 4

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P5.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["FAMAS"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
+local Name = "Abstract FAMAS"
@@ line 14 @@
-local Upgrade = "Base"
+local Upgrade = "Skin4"
````

#### Version 5

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P6.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["FAL"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "FAL"
+local Gun = "FAL"
````

#### Version 6

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P7.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["FAL"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Charge FAL"
+local Gun = "FAL"
+local Upgrade = "Skin1"
````

#### Version 7

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P8.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["FAL"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Frost FAL"
+local Gun = "FAL"
+local Upgrade = "Skin2"
````

#### Version 8

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P9.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["FAL"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Desert Camo FAL"
+local Gun = "FAL"
+local Upgrade = "Skin3"
````

#### Version 9

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P10.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["FAL"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Electro FAL"
+local Gun = "FAL"
+local Upgrade = "Skin4"
````

#### Version 10

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P11.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["M4"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "M4"
+local Gun = "M4"
````

#### Version 11

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P12.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["M4"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Berserker M4"
+local Gun = "M4"
+local Upgrade = "Skin1"
````

#### Version 12

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P13.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["M4"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Celestial M4"
+local Gun = "M4"
+local Upgrade = "Skin2"
````

#### Version 13

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P14.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["M4"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Winter Camo M4"
+local Gun = "M4"
+local Upgrade = "Skin3"
````

#### Version 14

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P15.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["M4"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Comic M4"
+local Gun = "M4"
+local Upgrade = "Skin4"
````

#### Version 15

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P16.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["SCAR-H"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "SCAR-H"
+local Gun = "SCAR-H"
````

#### Version 16

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P17.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["SCAR-H"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Crimson SCAR-H"
+local Gun = "SCAR-H"
+local Upgrade = "Skin1"
````

#### Version 17

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P18.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["SCAR-H"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Neon-Rider SCAR-H"
+local Gun = "SCAR-H"
+local Upgrade = "Skin2"
````

#### Version 18

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P19.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["SCAR-H"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Forest Camo SCAR-H"
+local Gun = "SCAR-H"
+local Upgrade = "Skin3"
````

#### Version 19

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P20.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["SCAR-H"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Qubix SCAR-H"
+local Gun = "SCAR-H"
+local Upgrade = "Skin4"
````

#### Version 20

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P21.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["AK-47"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "AK-47"
+local Gun = "AK-47"
````

#### Version 21

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P22.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["AK-47"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Asiimov AK-47"
+local Gun = "AK-47"
+local Upgrade = "Skin1"
````

#### Version 22

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P23.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["AK-47"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Vice AK-47"
+local Gun = "AK-47"
+local Upgrade = "Skin2"
````

#### Version 23

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P24.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["AK-47"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Urban Camo AK-47"
+local Gun = "AK-47"
+local Upgrade = "Skin3"
````

#### Version 24

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P25.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Rifles"]["AK-47"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Damascus AK-47"
+local Gun = "AK-47"
+local Upgrade = "Skin4"
````

#### Version 25

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P1.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Sawed-off"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "Sawed-off"
+local Gun = "Sawed-off"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 26

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P2.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Sawed-off"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Electro Sawed-off"
+local Gun = "Sawed-off"
+local Upgrade = "Skin1"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 27

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P3.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Sawed-off"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Corrupted Apple Sawed-off"
+local Gun = "Sawed-off"
+local Upgrade = "Skin2"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 28

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P4.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Sawed-off"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Urban Camo Sawed-off"
+local Gun = "Sawed-off"
+local Upgrade = "Skin3"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 29

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P5.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Sawed-off"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Black Splattered Sawed-off"
+local Gun = "Sawed-off"
+local Upgrade = "Skin4"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 30

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P6.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Nova"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "Nova"
+local Gun = "Nova"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.5)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 31

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P7.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Nova"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Midnight Nova"
+local Gun = "Nova"
+local Upgrade = "Skin1"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.5)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 32

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P8.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Nova"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Polished Wood Nova"
+local Gun = "Nova"
+local Upgrade = "Skin2"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.5)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 33

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P9.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Nova"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Forest Camo Nova"
+local Gun = "Nova"
+local Upgrade = "Skin3"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.5)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 34

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P10.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Nova"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Rocket Pop Nova"
+local Gun = "Nova"
+local Upgrade = "Skin4"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.5)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 35

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P11.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["MAG-7"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "MAG-7"
+local Gun = "MAG-7"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,1.5)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 36

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P12.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["MAG-7"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Ocean Breeze MAG-7"
+local Gun = "MAG-7"
+local Upgrade = "Skin1"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,1.5)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 37

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P13.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["MAG-7"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Bumblebee MAG-7"
+local Gun = "MAG-7"
+local Upgrade = "Skin2"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,1.5)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 38

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P14.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["MAG-7"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Digital Camo MAG-7"
+local Gun = "MAG-7"
+local Upgrade = "Skin3"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,1.5)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 39

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P15.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["MAG-7"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Pixel MAG-7"
+local Gun = "MAG-7"
+local Upgrade = "Skin4"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,1.5)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 40

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P16.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["XM1014"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "XM1014"
+local Gun = "XM1014"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.75)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 41

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P17.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["XM1014"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Chocolate XM1014"
+local Gun = "XM1014"
+local Upgrade = "Skin1"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.75)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 42

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P18.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["XM1014"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Navy XM1014"
+local Gun = "XM1014"
+local Upgrade = "Skin2"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.75)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 43

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P19.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["XM1014"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Winter Camo XM1014"
+local Gun = "XM1014"
+local Upgrade = "Skin3"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.75)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 44

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P20.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["XM1014"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Illusion XM1014"
+local Gun = "XM1014"
+local Upgrade = "Skin4"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.75)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 45

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P21.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Remington"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "Remington"
+local Gun = "Remington"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.75)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 46

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P22.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Remington"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Forest Remington"
+local Gun = "Remington"
+local Upgrade = "Skin1"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.75)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 47

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P23.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Remington"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Cookies 'n Cream Remington"
+local Gun = "Remington"
+local Upgrade = "Skin2"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.75)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 48

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P24.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Remington"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Grasslands Camo Remington"
+local Gun = "Remington"
+local Upgrade = "Skin3"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.75)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 49

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P25.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Shotguns"]["Remington"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "American Liberty Remington"
+local Gun = "Remington"
+local Upgrade = "Skin4"
@@ line 18 @@
-local offsetValue = Vector3.new(0,0,2)
+local offsetValue = Vector3.new(0,0,2.75)
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Shotguns"][Gun][Upgrade]
````

#### Version 50

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P1.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["MAC-10"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "MAC-10"
+local Gun = "MAC-10"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 51

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P2.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["MAC-10"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Poison MAC-10"
+local Gun = "MAC-10"
+local Upgrade = "Skin1"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 52

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P3.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["MAC-10"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Lightning MAC-10"
+local Gun = "MAC-10"
+local Upgrade = "Skin2"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 53

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P4.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["MAC-10"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Desert Camo MAC-10"
+local Gun = "MAC-10"
+local Upgrade = "Skin3"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 54

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P5.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["MAC-10"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Confetti MAC-10"
+local Gun = "MAC-10"
+local Upgrade = "Skin4"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 55

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P6.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["Uzi"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "Uzi"
+local Gun = "Uzi"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 56

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P7.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["Uzi"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Chocolate Uzi"
+local Gun = "Uzi"
+local Upgrade = "Skin1"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 57

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P8.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["Uzi"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Whiteout Uzi"
+local Gun = "Uzi"
+local Upgrade = "Skin2"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 58

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P9.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["Uzi"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Navy Camo Uzi"
+local Gun = "Uzi"
+local Upgrade = "Skin3"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 59

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P10.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["Uzi"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Neon Blossom Uzi"
+local Gun = "Uzi"
+local Upgrade = "Skin4"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 60

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P11.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["MP5"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "MP5"
+local Gun = "MP5"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 61

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P12.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["MP5"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Sunshine MP5"
+local Gun = "MP5"
+local Upgrade = "Skin1"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 62

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P13.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["MP5"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Code Orange MP5"
+local Gun = "MP5"
+local Upgrade = "Skin2"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 63

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P14.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["MP5"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Digital Camo MP5"
+local Gun = "MP5"
+local Upgrade = "Skin3"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 64

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P15.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["MP5"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Ocean MP5"
+local Gun = "MP5"
+local Upgrade = "Skin4"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 65

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P16.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["P90"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "P90"
+local Gun = "P90"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 66

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P17.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["P90"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Atlantic P90"
+local Gun = "P90"
+local Upgrade = "Skin1"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 67

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P18.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["P90"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Magenta P90"
+local Gun = "P90"
+local Upgrade = "Skin2"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 68

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P19.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["P90"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Red Urban Camo P90"
+local Gun = "P90"
+local Upgrade = "Skin3"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 69

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P20.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["P90"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Zig-Zag P90"
+local Gun = "P90"
+local Upgrade = "Skin4"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 70

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P21.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["Scorpion"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "Scorpion"
+local Gun = "Scorpion"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 71

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P22.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["Scorpion"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Desert Scorpion"
+local Gun = "Scorpion"
+local Upgrade = "Skin1"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 72

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P23.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["Scorpion"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Amethyst Scorpion"
+local Gun = "Scorpion"
+local Upgrade = "Skin2"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 73

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P24.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["Scorpion"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Urban Camo Scorpion"
+local Gun = "Scorpion"
+local Upgrade = "Skin3"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 74

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P25.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["SMGs"]["Scorpion"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Plaid Scorpion"
+local Gun = "Scorpion"
+local Upgrade = "Skin4"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["SMGs"][Gun][Upgrade]
````

#### Version 75

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P1.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["M24"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "M24"
+local Gun = "M24"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 76

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P2.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["M24"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Blueberry M24"
+local Gun = "M24"
+local Upgrade = "Skin1"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 77

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P3.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["M24"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Safari M24"
+local Gun = "M24"
+local Upgrade = "Skin2"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 78

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P4.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["M24"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Desert Camo M24"
+local Gun = "M24"
+local Upgrade = "Skin3"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 79

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P5.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["M24"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Glass M24"
+local Gun = "M24"
+local Upgrade = "Skin4"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 80

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P6.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["SSG-08"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "SSG-08"
+local Gun = "SSG-08"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 81

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P7.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["SSG-08"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Candy Paint SSG-08"
+local Gun = "SSG-08"
+local Upgrade = "Skin1"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 82

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P8.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["SSG-08"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Crush SSG-08"
+local Gun = "SSG-08"
+local Upgrade = "Skin2"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 83

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P9.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["SSG-08"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Digital Camo SSG-08"
+local Gun = "SSG-08"
+local Upgrade = "Skin3"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 84

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P10.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["SSG-08"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Stained SSG-08"
+local Gun = "SSG-08"
+local Upgrade = "Skin4"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 85

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P11.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["M98B"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "M98B"
+local Gun = "M98B"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 86

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P12.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["M98B"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Snake M98B"
+local Gun = "M98B"
+local Upgrade = "Skin1"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 87

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P13.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["M98B"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Team Red M98B"
+local Gun = "M98B"
+local Upgrade = "Skin2"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 88

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P14.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["M98B"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Blue Camo M98B"
+local Gun = "M98B"
+local Upgrade = "Skin3"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 89

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P15.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["M98B"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Galaxy M98B"
+local Gun = "M98B"
+local Upgrade = "Skin4"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 90

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P16.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["SRR61"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "SRR61"
+local Gun = "SRR61"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 91

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P17.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["SRR61"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Plum SRR61"
+local Gun = "SRR61"
+local Upgrade = "Skin1"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 92

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P18.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["SRR61"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Team Blue SRR61"
+local Gun = "SRR61"
+local Upgrade = "Skin2"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 93

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P19.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["SRR61"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Urban Camo SRR61"
+local Gun = "SRR61"
+local Upgrade = "Skin3"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 94

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P20.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["SRR61"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Tribal SRR61"
+local Gun = "SRR61"
+local Upgrade = "Skin4"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 95

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P21.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["Barrett"]["Base"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
+local Name = "Barrett 50 Cal"
+local Gun = "Barrett"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 96

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P22.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["Barrett"]["Skin1"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Bronze Barrett 50 Cal"
+local Gun = "Barrett"
+local Upgrade = "Skin1"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 97

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P23.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["Barrett"]["Skin2"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Amethyst Barrett 50 Cal"
+local Gun = "Barrett"
+local Upgrade = "Skin2"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 98

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P24.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["Barrett"]["Skin3"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Artic Camo Barrett 50 Cal"
+local Gun = "Barrett"
+local Upgrade = "Skin3"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

#### Version 99

- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P25.Button.LocalScript`

````diff
@@ line 6 @@
-local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]
+local GunStats = itemTable.items["Snipers"]["Barrett"]["Skin4"]
@@ line 12 @@
-local Name = "FAMAS"
-local Gun = "FAMAS"
-local Upgrade = "Base"
+local Name = "Squiggle Barrett 50 Cal"
+local Gun = "Barrett"
+local Upgrade = "Skin4"
@@ line 34 @@
-	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
+	local owned = module.playerData["Guns"]["Snipers"][Gun][Upgrade]
````

### StarterGui/ScreenGui/Shop/GunFrame/Rifles/P1/LocalScript.client.luau

119 scripts in Studio. Exported from `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P1.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P1.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P2.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P3.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P4.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P5.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P6.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P7.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P8.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P9.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P10.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P1.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P2.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P3.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P4.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P5.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P6.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P7.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P8.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P9.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P10.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P11.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P12.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P13.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P14.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P15.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P16.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P17.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P18.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P19.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P20.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P21.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P22.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P23.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P24.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Snipers.P25.LocalScript`

#### Version 1

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P1.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P2.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P3.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P4.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P5.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P6.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P7.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P8.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P9.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P1.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P2.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P3.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P4.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P5.LocalScript`

````diff
@@ line 13 @@
-script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.6), part.Position + Vector3.new(0,0,0))
+script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.25), part.Position + Vector3.new(0,0,0))
````

#### Version 2

- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P10.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P11.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P12.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P13.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P14.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P15.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P16.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P17.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P18.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P19.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P20.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P21.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P22.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P23.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Pistols.P24.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P6.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P7.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P8.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P9.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P10.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P11.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P12.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P13.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P14.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P15.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P21.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P22.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P23.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P24.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P25.LocalScript`

````diff
@@ line 13 @@
-script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.6), part.Position + Vector3.new(0,0,0))
+script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.75), part.Position + Vector3.new(0,0,0))
````

#### Version 3

- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P16.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P17.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P18.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P19.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Rifles.P20.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P6.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P7.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P8.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P9.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P10.LocalScript`

````diff
@@ line 13 @@
-script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.6), part.Position + Vector3.new(0,0,0))
+script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.8), part.Position + Vector3.new(0,0,0))
````

#### Version 4

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P11.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P12.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P13.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P14.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P15.LocalScript`

````diff
@@ line 13 @@
-script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.6), part.Position + Vector3.new(0,0,0))
+script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1), part.Position + Vector3.new(0,0,0))
````

#### Version 5

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P16.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P17.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P18.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P19.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P20.LocalScript`

````diff
@@ line 13 @@
-script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.6), part.Position + Vector3.new(0,0,0))
+script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,2), part.Position + Vector3.new(0,0,0))
````

#### Version 6

- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P21.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P22.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P23.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P24.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.Shotguns.P25.LocalScript`

````diff
@@ line 13 @@
-script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.6), part.Position + Vector3.new(0,0,0))
+script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.85), part.Position + Vector3.new(0,0,0))
````

#### Version 7

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P11.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P12.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P13.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P14.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P15.LocalScript`

````diff
@@ line 13 @@
-script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.6), part.Position + Vector3.new(0,0,0))
+script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,2.1), part.Position + Vector3.new(0,0,0))
````

#### Version 8

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P16.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P17.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P18.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P19.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P20.LocalScript`

````diff
@@ line 13 @@
-script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.6), part.Position + Vector3.new(0,0,0))
+script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,2.25), part.Position + Vector3.new(0,0,0))
````

#### Version 9

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P21.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P22.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P23.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P24.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P25.LocalScript`

````diff
@@ line 13 @@
-script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.6), part.Position + Vector3.new(0,0,0))
+script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.5), part.Position + Vector3.new(0,0,0))
````

### StarterGui/ScreenGui/Shop/GunFrame/SMGs/P1/LocalScript.client.luau

5 scripts in Studio. Exported from `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P1.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P1.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P2.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P3.LocalScript`
- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P4.LocalScript`

#### Version 1

- `StarterGui.ScreenGui.Shop.GunFrame.SMGs.P5.LocalScript`

Differs only in blank lines or trailing whitespace.

### StarterGui/ScreenGui/Shop/GunFrame/Tutorial/LocalScript.client.luau

2 scripts in Studio. Exported from `StarterGui.ScreenGui.Shop.GunFrame.Tutorial.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Shop.GunFrame.Tutorial.LocalScript` (disabled)
- `StarterGui.ScreenGui.Shop.GunFrame.WepSelect.Tutorial.LocalScript` (disabled)

### StarterGui/ScreenGui/Shop/GunFrame/Tutorial2/LocalScript.client.luau

2 scripts in Studio. Exported from `StarterGui.ScreenGui.Shop.GunFrame.Tutorial2.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Shop.GunFrame.Tutorial2.LocalScript` (disabled)
- `StarterGui.ScreenGui.Shop.GunFrame.WepSelect.Tutorial2.LocalScript` (disabled)

### StarterGui/ScreenGui/Shop/GunFrame/WepSelect/Weapons/Prestige/TextButton/LocalScript.client.luau

5 scripts in Studio. Exported from `StarterGui.ScreenGui.Shop.GunFrame.WepSelect.Weapons.Prestige.TextButton.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Shop.GunFrame.WepSelect.Weapons.Prestige.TextButton.LocalScript`

#### Version 1

- `StarterGui.ScreenGui.Shop.GunFrame.WepSelect.Weapons.Weapon2.TextButton.LocalScript`

````diff
@@ line 25 @@
-	local owned = module.playerData["Guns"]["Heavys"].Unlocked
+	local owned = module.playerData["Guns"]["SMGs"].Unlocked
@@ line 27 @@
-	details.Damage.Image = "rbxgameasset://Images/3B"
+	details.Damage.Image = "rbxgameasset://Images/2B"
@@ line 29 @@
-	details.AttackSpeed.Image = "rbxgameasset://Images/4B"
+	details.AttackSpeed.Image = "rbxgameasset://Images/5B"
@@ line 31 @@
-	details.Clip.Image = "rbxgameasset://Images/5B"
+	details.Clip.Image = "rbxgameasset://Images/3B"
````

#### Version 2

- `StarterGui.ScreenGui.Shop.GunFrame.WepSelect.Weapons.Weapon3.TextButton.LocalScript`

````diff
@@ line 25 @@
-	local owned = module.playerData["Guns"]["Heavys"].Unlocked
+	local owned = module.playerData["Guns"]["Shotguns"].Unlocked
@@ line 27 @@
-	details.Damage.Image = "rbxgameasset://Images/3B"
+	details.Damage.Image = "rbxgameasset://Images/5B"
@@ line 29 @@
-	details.AttackSpeed.Image = "rbxgameasset://Images/4B"
+	details.AttackSpeed.Image = "rbxgameasset://Images/2B"
@@ line 31 @@
-	details.Clip.Image = "rbxgameasset://Images/5B"
+	details.Clip.Image = "rbxgameasset://Images/2B"
@@ line 33 @@
-	details.Range.Image = "rbxgameasset://Images/2B"
+	details.Range.Image = "rbxgameasset://Images/1B"
````

#### Version 3

- `StarterGui.ScreenGui.Shop.GunFrame.WepSelect.Weapons.Weapon4.TextButton.LocalScript`

````diff
@@ line 25 @@
-	local owned = module.playerData["Guns"]["Heavys"].Unlocked
+	local owned = module.playerData["Guns"]["Rifles"].Unlocked
@@ line 29 @@
-	details.AttackSpeed.Image = "rbxgameasset://Images/4B"
+	details.AttackSpeed.Image = "rbxgameasset://Images/3B"
@@ line 31 @@
-	details.Clip.Image = "rbxgameasset://Images/5B"
+	details.Clip.Image = "rbxgameasset://Images/3B"
@@ line 33 @@
-	details.Range.Image = "rbxgameasset://Images/2B"
+	details.Range.Image = "rbxgameasset://Images/3B"
````

#### Version 4

- `StarterGui.ScreenGui.Shop.GunFrame.WepSelect.Weapons.Weapon5.TextButton.LocalScript`

````diff
@@ line 25 @@
-	local owned = module.playerData["Guns"]["Heavys"].Unlocked
+	local owned = module.playerData["Guns"]["Snipers"].Unlocked
@@ line 27 @@
-	details.Damage.Image = "rbxgameasset://Images/3B"
+	details.Damage.Image = "rbxgameasset://Images/4B"
@@ line 29 @@
-	details.AttackSpeed.Image = "rbxgameasset://Images/4B"
+	details.AttackSpeed.Image = "rbxgameasset://Images/1B"
@@ line 31 @@
-	details.Clip.Image = "rbxgameasset://Images/5B"
+	details.Clip.Image = "rbxgameasset://Images/2B"
@@ line 33 @@
-	details.Range.Image = "rbxgameasset://Images/2B"
+	details.Range.Image = "rbxgameasset://Images/5B"
````

### StarterGui/ScreenGui/StarterDeal/Purchase/TextButton/LocalScript.client.luau

2 scripts in Studio. Exported from `StarterGui.ScreenGui.StarterDeal.Purchase.TextButton.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.StarterDeal.Purchase.TextButton.LocalScript`

#### Version 1

- `StarterGui.ScreenGui.StarterDeal.Purchase [2].TextButton.LocalScript`

````diff
@@ line 21 @@
-		local owned = module.playerData["Misc"]["SmallPack"]
+		local owned = module.playerData["Misc"]["LargePack"]
@@ line 24 @@
-			MarketplaceService:PromptProductPurchase(player, 946062465)
+			MarketplaceService:PromptProductPurchase(player, 946062471)
````

### StarterGui/ScreenGui/Settings/Background (2)/Frame/Setting/TextButton/LocalScript.client.luau

5 scripts in Studio. Exported from `StarterGui.ScreenGui.Settings.Background [2].Frame.Setting.TextButton.LocalScript`.

Identical to the file:

- `StarterGui.ScreenGui.Settings.Background [2].Frame.Setting.TextButton.LocalScript`

#### Version 1

- `StarterGui.ScreenGui.Settings.Background [2].Frame [2].Setting.TextButton.LocalScript`

````diff
@@ line 11 @@
-			remote:FireServer("Sell")
+			remote:FireServer("Effects")
@@ line 21 @@
-			remote:FireServer("Sell")
+			remote:FireServer("Effects")
````

#### Version 2

- `StarterGui.ScreenGui.Settings.Background [2].Frame [3].Setting.TextButton.LocalScript`

````diff
@@ line 11 @@
-			remote:FireServer("Sell")
+			remote:FireServer("Music")
@@ line 21 @@
-			remote:FireServer("Sell")
+			remote:FireServer("Music")
````

#### Version 3

- `StarterGui.ScreenGui.Settings.Background [2].Frame [4].Setting.TextButton.LocalScript`

````diff
@@ line 11 @@
-			remote:FireServer("Sell")
+			remote:FireServer("Stats")
@@ line 21 @@
-			remote:FireServer("Sell")
+			remote:FireServer("Stats")
````

#### Version 4

- `StarterGui.ScreenGui.Settings.Background [2].Frame [6].Setting.TextButton.LocalScript`

````diff
@@ line 11 @@
-			remote:FireServer("Sell")
+			remote:FireServer("Event")
@@ line 21 @@
-			remote:FireServer("Sell")
+			remote:FireServer("Event")
````

### ServerStorage/Pistols/Base/Glock/Shooting.client.luau

25 scripts in Studio. Exported from `ServerStorage.Pistols.Base.Glock.Shooting`.

Identical to the file:

- `ServerStorage.Pistols.Base.Glock.Shooting`
- `ServerStorage.Pistols.Base.M1911.Shooting`
- `ServerStorage.Pistols.Skin1.Glock.Shooting`
- `ServerStorage.Pistols.Skin1.M1911.Shooting`
- `ServerStorage.Pistols.Skin2.Glock.Shooting`
- `ServerStorage.Pistols.Skin2.M1911.Shooting`
- `ServerStorage.Pistols.Skin3.Glock.Shooting`
- `ServerStorage.Pistols.Skin3.M1911.Shooting`
- `ServerStorage.Pistols.Skin4.Glock.Shooting`
- `ServerStorage.Pistols.Skin4.M1911.Shooting`

#### Version 1

- `ServerStorage.Pistols.Base.357 Magnum.Shooting`
- `ServerStorage.Pistols.Skin1.357 Magnum.Shooting`
- `ServerStorage.Pistols.Skin2.357 Magnum.Shooting`
- `ServerStorage.Pistols.Skin3.357 Magnum.Shooting`
- `ServerStorage.Pistols.Skin4.357 Magnum.Shooting`

````diff
@@ line 6 @@
-local shots = 20
+local shots = 6
@@ line 26 @@
-	TextLabel.Text = Ammo.Value.." / 20"
+	TextLabel.Text = Ammo.Value.." / 6"
@@ line 108 @@
-			TextLabel.Text = Ammo.Value.." / 20"
+			TextLabel.Text = Ammo.Value.." / 6"
@@ line 127 @@
-			TextLabel.Text = Ammo.Value.." / 20"
+			TextLabel.Text = Ammo.Value.." / 6"
@@ line 143 @@
-		TextLabel.Text = Ammo.Value.." / 20"
+		TextLabel.Text = Ammo.Value.." / 6"
````

#### Version 2

- `ServerStorage.Pistols.Base.Deagle.Shooting`
- `ServerStorage.Pistols.Skin1.Deagle.Shooting`
- `ServerStorage.Pistols.Skin2.Deagle.Shooting`
- `ServerStorage.Pistols.Skin3.Deagle.Shooting`
- `ServerStorage.Pistols.Skin4.Deagle.Shooting`

````diff
@@ line 137 @@
-		reloadRemote:FireServer(tool, "Remington")
+		reloadRemote:FireServer(tool, "MAC-10")
@@ line 142 @@
-		reloadRemote:FireServer(tool, "Remington")
+		reloadRemote:FireServer(tool, "MAC-10")
````

#### Version 3

- `ServerStorage.Pistols.Base.Tec-9.Shooting`
- `ServerStorage.Pistols.Skin1.Tec-9.Shooting`
- `ServerStorage.Pistols.Skin2.Tec-9.Shooting`
- `ServerStorage.Pistols.Skin3.Tec-9.Shooting`
- `ServerStorage.Pistols.Skin4.Tec-9.Shooting`

````diff
@@ line 137 @@
-		reloadRemote:FireServer(tool, "Remington")
+		reloadRemote:FireServer(tool, "Tec-9")
@@ line 142 @@
-		reloadRemote:FireServer(tool, "Remington")
+		reloadRemote:FireServer(tool, "Tec-9")
````

### ServerStorage/Rifles/Base/AK-47/Shooting.client.luau

25 scripts in Studio. Exported from `ServerStorage.Rifles.Base.AK-47.Shooting`.

Identical to the file:

- `ServerStorage.Rifles.Base.AK-47.Shooting`
- `ServerStorage.Rifles.Base.M4.Shooting`
- `ServerStorage.Rifles.Base.SCAR-H.Shooting`
- `ServerStorage.Rifles.Skin1.AK-47.Shooting`
- `ServerStorage.Rifles.Skin1.M4.Shooting`
- `ServerStorage.Rifles.Skin1.SCAR-H.Shooting`
- `ServerStorage.Rifles.Skin2.AK-47.Shooting`
- `ServerStorage.Rifles.Skin2.M4.Shooting`
- `ServerStorage.Rifles.Skin2.SCAR-H.Shooting`
- `ServerStorage.Rifles.Skin3.AK-47.Shooting`
- `ServerStorage.Rifles.Skin3.M4.Shooting`
- `ServerStorage.Rifles.Skin3.SCAR-H.Shooting`
- `ServerStorage.Rifles.Skin4.AK-47.Shooting`
- `ServerStorage.Rifles.Skin4.M4.Shooting`
- `ServerStorage.Rifles.Skin4.SCAR-H.Shooting`

#### Version 1

- `ServerStorage.Rifles.Base.FAL.Shooting`
- `ServerStorage.Rifles.Base.FAMAS.Shooting`
- `ServerStorage.Rifles.Skin1.FAL.Shooting`
- `ServerStorage.Rifles.Skin1.FAMAS.Shooting`
- `ServerStorage.Rifles.Skin2.FAL.Shooting`
- `ServerStorage.Rifles.Skin2.FAMAS.Shooting`
- `ServerStorage.Rifles.Skin3.FAL.Shooting`
- `ServerStorage.Rifles.Skin3.FAMAS.Shooting`
- `ServerStorage.Rifles.Skin4.FAL.Shooting`
- `ServerStorage.Rifles.Skin4.FAMAS.Shooting`

````diff
@@ line 159 @@
-		reloadRemote:FireServer(tool, "MAC-10")
+		reloadRemote:FireServer(tool, "Remington")
@@ line 164 @@
-		reloadRemote:FireServer(tool, "MAC-10")
+		reloadRemote:FireServer(tool, "Remington")
````

### ServerStorage/Shotguns/Base/MAG-7/GripToMotor6D.server.luau

17 scripts in Studio. Exported from `ServerStorage.Shotguns.Base.MAG-7.GripToMotor6D`.

Identical to the file:

- `ServerStorage.Shotguns.Base.MAG-7.GripToMotor6D` (disabled)
- `ServerStorage.Shotguns.Base.Nova.GripToMotor6D` (disabled)
- `ServerStorage.Shotguns.Base.XM1014.GripToMotor6D` (disabled)
- `ServerStorage.Sawed-off.GripToMotor6D` (disabled)
- `ServerStorage.Shotguns.Skin1.MAG-7.GripToMotor6D` (disabled)
- `ServerStorage.Shotguns.Skin1.Nova.GripToMotor6D` (disabled)
- `ServerStorage.Shotguns.Skin1.XM1014.GripToMotor6D` (disabled)
- `ServerStorage.Shotguns.Skin2.MAG-7.GripToMotor6D` (disabled)
- `ServerStorage.Shotguns.Skin2.Nova.GripToMotor6D` (disabled)
- `ServerStorage.Shotguns.Skin2.XM1014.GripToMotor6D` (disabled)
- `ServerStorage.Shotguns.Skin3.MAG-7.GripToMotor6D` (disabled)
- `ServerStorage.Shotguns.Skin3.Nova.GripToMotor6D` (disabled)
- `ServerStorage.Shotguns.Skin3.XM1014.GripToMotor6D` (disabled)
- `ServerStorage.Shotguns.Skin4.MAG-7.GripToMotor6D` (disabled)
- `ServerStorage.Shotguns.Skin4.Nova.GripToMotor6D` (disabled)
- `ServerStorage.Shotguns.Skin4.XM1014.GripToMotor6D` (disabled)
- `ServerStorage.XM1014.GripToMotor6D` (disabled)

### ServerStorage/Shotguns/Base/MAG-7/Shooting.client.luau

10 scripts in Studio. Exported from `ServerStorage.Shotguns.Base.MAG-7.Shooting`.

Identical to the file:

- `ServerStorage.Shotguns.Base.MAG-7.Shooting`
- `ServerStorage.Shotguns.Base.Nova.Shooting`
- `ServerStorage.Shotguns.Skin1.MAG-7.Shooting`
- `ServerStorage.Shotguns.Skin1.Nova.Shooting`
- `ServerStorage.Shotguns.Skin2.MAG-7.Shooting`
- `ServerStorage.Shotguns.Skin2.Nova.Shooting`
- `ServerStorage.Shotguns.Skin3.MAG-7.Shooting`
- `ServerStorage.Shotguns.Skin3.Nova.Shooting`
- `ServerStorage.Shotguns.Skin4.MAG-7.Shooting`
- `ServerStorage.Shotguns.Skin4.Nova.Shooting`

### ServerStorage/Shotguns/Base/Remington/Shooting.client.luau

15 scripts in Studio. Exported from `ServerStorage.Shotguns.Base.Remington.Shooting`.

Identical to the file:

- `ServerStorage.Shotguns.Base.Remington.Shooting`
- `ServerStorage.Shotguns.Base.Sawed-off.Shooting`
- `ServerStorage.Shotguns.Base.XM1014.Shooting`
- `ServerStorage.Shotguns.Skin1.Remington.Shooting`
- `ServerStorage.Shotguns.Skin1.Sawed-off.Shooting`
- `ServerStorage.Shotguns.Skin1.XM1014.Shooting`
- `ServerStorage.Shotguns.Skin2.Remington.Shooting`
- `ServerStorage.Shotguns.Skin2.Sawed-off.Shooting`
- `ServerStorage.Shotguns.Skin2.XM1014.Shooting`
- `ServerStorage.Shotguns.Skin3.Remington.Shooting`
- `ServerStorage.Shotguns.Skin3.Sawed-off.Shooting`
- `ServerStorage.Shotguns.Skin3.XM1014.Shooting`
- `ServerStorage.Shotguns.Skin4.Remington.Shooting`
- `ServerStorage.Shotguns.Skin4.Sawed-off.Shooting`
- `ServerStorage.Shotguns.Skin4.XM1014.Shooting`

### ServerStorage/SMGs/Base/MP5/Shooting.client.luau

25 scripts in Studio. Exported from `ServerStorage.SMGs.Base.MP5.Shooting`.

Identical to the file:

- `ServerStorage.SMGs.Base.MP5.Shooting`
- `ServerStorage.SMGs.Base.P90.Shooting`
- `ServerStorage.SMGs.Skin1.MAC-10.Shooting`
- `ServerStorage.SMGs.Skin1.MP5.Shooting`
- `ServerStorage.SMGs.Skin1.P90.Shooting`
- `ServerStorage.SMGs.Skin2.MAC-10.Shooting`
- `ServerStorage.SMGs.Skin2.MP5.Shooting`
- `ServerStorage.SMGs.Skin2.P90.Shooting`
- `ServerStorage.SMGs.Skin3.MAC-10.Shooting`
- `ServerStorage.SMGs.Skin3.MP5.Shooting`
- `ServerStorage.SMGs.Skin3.P90.Shooting`
- `ServerStorage.SMGs.Skin4.MAC-10.Shooting`
- `ServerStorage.SMGs.Skin4.MP5.Shooting`
- `ServerStorage.SMGs.Skin4.P90.Shooting`

#### Version 1

- `ServerStorage.SMGs.Base.MAC-10.Shooting`

Differs only in blank lines or trailing whitespace.

#### Version 2

- `ServerStorage.SMGs.Base.Scorpion.Shooting`
- `ServerStorage.SMGs.Skin1.Scorpion.Shooting`
- `ServerStorage.SMGs.Skin2.Scorpion.Shooting`
- `ServerStorage.SMGs.Skin3.Scorpion.Shooting`
- `ServerStorage.SMGs.Skin4.Scorpion.Shooting`

````diff
@@ line 160 @@
-		reloadRemote:FireServer(tool, "MAC-10")
+		reloadRemote:FireServer(tool, "Scorpion")
@@ line 165 @@
-		reloadRemote:FireServer(tool, "MAC-10")
+		reloadRemote:FireServer(tool, "Scorpion")
````

#### Version 3

- `ServerStorage.SMGs.Base.Uzi.Shooting`
- `ServerStorage.SMGs.Skin1.Uzi.Shooting`
- `ServerStorage.SMGs.Skin2.Uzi.Shooting`
- `ServerStorage.SMGs.Skin3.Uzi.Shooting`
- `ServerStorage.SMGs.Skin4.Uzi.Shooting`

````diff
@@ line 160 @@
-		reloadRemote:FireServer(tool, "MAC-10")
+		reloadRemote:FireServer(tool, "Remington")
@@ line 165 @@
-		reloadRemote:FireServer(tool, "MAC-10")
+		reloadRemote:FireServer(tool, "Remington")
````

### ServerStorage/Snipers/Base/Barrett/Shooting.client.luau

15 scripts in Studio. Exported from `ServerStorage.Snipers.Base.Barrett.Shooting`.

Identical to the file:

- `ServerStorage.Snipers.Base.Barrett.Shooting`
- `ServerStorage.Snipers.Skin1.Barrett.Shooting`
- `ServerStorage.Snipers.Skin2.Barrett.Shooting`
- `ServerStorage.Snipers.Skin3.Barrett.Shooting`
- `ServerStorage.Snipers.Skin4.Barrett.Shooting`

#### Version 1

- `ServerStorage.Snipers.Base.M98B.Shooting`
- `ServerStorage.Snipers.Skin1.M98B.Shooting`
- `ServerStorage.Snipers.Skin2.M98B.Shooting`
- `ServerStorage.Snipers.Skin3.M98B.Shooting`
- `ServerStorage.Snipers.Skin4.M98B.Shooting`

Differs only in blank lines or trailing whitespace.

#### Version 2

- `ServerStorage.Snipers.Base.SSG-08.Shooting`
- `ServerStorage.Snipers.Skin1.SSG-08.Shooting`
- `ServerStorage.Snipers.Skin2.SSG-08.Shooting`
- `ServerStorage.Snipers.Skin3.SSG-08.Shooting`
- `ServerStorage.Snipers.Skin4.SSG-08.Shooting`

````diff
@@ line 191 @@
-		wait(1.55)
+		wait(1.5)
````

### ServerStorage/Snipers/Base/M24/Shooting.client.luau

5 scripts in Studio. Exported from `ServerStorage.Snipers.Base.M24.Shooting`.

Identical to the file:

- `ServerStorage.Snipers.Base.M24.Shooting`
- `ServerStorage.Snipers.Skin1.M24.Shooting`
- `ServerStorage.Snipers.Skin2.M24.Shooting`
- `ServerStorage.Snipers.Skin3.M24.Shooting`
- `ServerStorage.Snipers.Skin4.M24.Shooting`

### ServerStorage/Snipers/Base/SRR61/Shooting.client.luau

5 scripts in Studio. Exported from `ServerStorage.Snipers.Base.SRR61.Shooting`.

Identical to the file:

- `ServerStorage.Snipers.Base.SRR61.Shooting`
- `ServerStorage.Snipers.Skin1.SRR61.Shooting`
- `ServerStorage.Snipers.Skin2.SRR61.Shooting`
- `ServerStorage.Snipers.Skin3.SRR61.Shooting`
- `ServerStorage.Snipers.Skin4.SRR61.Shooting`

### ServerStorage/SMG/Weld.server.luau

2 scripts in Studio. Exported from `ServerStorage.SMG.Weld`.

Identical to the file:

- `ServerStorage.SMG.Weld`
- `Workspace.Glock.Weld`

### ServerStorage/SMG/WeldBackup.client.luau

2 scripts in Studio. Exported from `ServerStorage.SMG.WeldBackup`.

Identical to the file:

- `ServerStorage.SMG.WeldBackup`
- `Workspace.Glock.WeldBackup`

### ServerStorage/Titles/FrameBase/Frame/Script.server.luau

2 scripts in Studio. Exported from `ServerStorage.Titles.FrameBase.Frame.Script`.

Identical to the file:

- `ServerStorage.Titles.FrameBase.Frame.Script`
- `ServerStorage.UseLater (USE THIS).Titles [2].FrameBase.Frame.Script`

### Workspace/bank/SELL/Script.server.luau

3 scripts in Studio. Exported from `Workspace.bank.SELL.Script`.

Identical to the file:

- `Workspace.bank.SELL.Script`
- `Workspace.ThreeDTextObject.Script`
- `Workspace.ThreeDTextObject [2].Script`

### Workspace/Coin/Script.server.luau

20 scripts in Studio. Exported from `Workspace.Coin.Script`.

Identical to the file:

- `Workspace.Coin.Script`
- `Workspace.Coin [2].Script`
- `Workspace.Coin [3].Script`
- `Workspace.Coin [4].Script`
- `Workspace.Coin [5].Script`
- `Workspace.Coin [6].Script`
- `Workspace.Coin [7].Script`
- `Workspace.Coin [8].Script`
- `Workspace.Coin [9].Script`
- `Workspace.Coin [10].Script`
- `Workspace.Coin [11].Script`
- `Workspace.Coin [12].Script`
- `Workspace.Coin [13].Script`
- `Workspace.Coin [14].Script`
- `Workspace.Coin [15].Script`
- `Workspace.Coin [16].Script`
- `Workspace.Coin [17].Script`
- `Workspace.Coin [18].Script`
- `Workspace.Coin [19].Script`
- `Workspace.Coin [20].Script`

### Workspace/dummy lvl1/Head/BillboardGui/Frame/Home/Change/Script.server.luau

3 scripts in Studio. Exported from `Workspace.dummy lvl1.Head.BillboardGui.Frame.Home.Change.Script`.

Identical to the file:

- `Workspace.dummy lvl1.Head.BillboardGui.Frame.Home.Change.Script`

#### Version 1

- `Workspace.dummy lvl1 [2].Head.BillboardGui.Frame.Home.Change.Script`

````diff
@@ line 23 @@
-		script.Parent.Parent.Parent.Number.Text = num.." / 2.5K"
+		script.Parent.Parent.Parent.Number.Text = num.." / 10K"
@@ line 36 @@
-		script.Parent.Parent.Parent.Number.Text = "2.5K / 2.5K"
+		script.Parent.Parent.Parent.Number.Text = "10K / 10K"
````

#### Version 2

- `Workspace.dummy lvl1 [3].Head.BillboardGui.Frame.Home.Change.Script`

````diff
@@ line 23 @@
-		script.Parent.Parent.Parent.Number.Text = num.." / 2.5K"
+		script.Parent.Parent.Parent.Number.Text = num.." / 100K"
@@ line 36 @@
-		script.Parent.Parent.Parent.Number.Text = "2.5K / 2.5K"
+		script.Parent.Parent.Parent.Number.Text = "100K / 100K"
````

### Workspace/Eggs/Dominus/Script.server.luau

3 scripts in Studio. Exported from `Workspace.Eggs.Dominus.Script`.

Identical to the file:

- `Workspace.Eggs.Dominus.Script`
- `Workspace.Eggs.Mammal.Script`
- `Workspace.Eggs.Ocean.Script`

### Workspace/Flags/Flag3/Script.server.luau

3 scripts in Studio. Exported from `Workspace.Flags.Flag3.Script`.

Identical to the file:

- `Workspace.Flags.Flag3.Script`

#### Version 1

- `Workspace.Flags.Flag4.Script`

````diff
@@ line 4 @@
-local BottomPoint = workspace.IgnoreFolder:WaitForChild("Flag3Bottom").Position.Y
-local TopPoint = workspace.IgnoreFolder:WaitForChild("Flag3Top").Position.Y
+local BottomPoint = workspace.IgnoreFolder:WaitForChild("Flag4Bottom").Position.Y
+local TopPoint = workspace.IgnoreFolder:WaitForChild("Flag4Top").Position.Y
@@ line 7 @@
-local Area = workspace.IgnoreFolder:WaitForChild("Flag3Area")
+local Area = workspace.IgnoreFolder:WaitForChild("Flag4Area")
@@ line 99 @@
-			Flag.Position = Vector3.new(-156.111, 46.448, 8.233)
+			Flag.Position = Vector3.new(-87.017, 20.348, -337.068)
````

#### Version 2

- `Workspace.Flags.Flag5.Script`

````diff
@@ line 4 @@
-local BottomPoint = workspace.IgnoreFolder:WaitForChild("Flag3Bottom").Position.Y
-local TopPoint = workspace.IgnoreFolder:WaitForChild("Flag3Top").Position.Y
+local BottomPoint = workspace.IgnoreFolder:WaitForChild("Flag5Bottom").Position.Y
+local TopPoint = workspace.IgnoreFolder:WaitForChild("Flag5Top").Position.Y
@@ line 7 @@
-local Area = workspace.IgnoreFolder:WaitForChild("Flag3Area")
+local Area = workspace.IgnoreFolder:WaitForChild("Flag5Area")
@@ line 99 @@
-			Flag.Position = Vector3.new(-156.111, 46.448, 8.233)
+			Flag.Position = Vector3.new(234.719, 19.549, -654.605)
````

### Workspace/MoneyLB/Script.server.luau

2 scripts in Studio. Exported from `Workspace.MoneyLB.Script`.

Identical to the file:

- `Workspace.MoneyLB.Script`

#### Version 1

- `Workspace.Model [2].GemsLB.Script`

````diff
@@ line 3 @@
-local Data = DataStoreService:GetOrderedDataStore("MoneyData3")
+local Data = DataStoreService:GetOrderedDataStore("GemsData2")
````

### ServerStorage/Test/Barrett/Shooting.client.luau

3 scripts in Studio. Exported from `ServerStorage.Test.Barrett.Shooting`.

Identical to the file:

- `ServerStorage.Test.Barrett.Shooting`
- `ServerStorage.Test.M98B.Shooting`

#### Version 1

- `ServerStorage.Test.SSG08.Shooting`

````diff
@@ line 190 @@
-		wait(1.55)
+		wait(1.5)
````
