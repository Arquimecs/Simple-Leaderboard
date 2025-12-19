
local LeaderboardManager = {}
local DataStoreService = game:GetService("DataStoreService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CashOrderedDataStore = DataStoreService:GetOrderedDataStore("CashLeaderboard")
local EarnersOrderedDataStore = DataStoreService:GetOrderedDataStore("EarnersLeaderboard")
local RebirthsOrderedDataStore = DataStoreService:GetOrderedDataStore("RebirthsLeaderboard")
local Leaderboards = workspace.Leaderboards
local Shared = ReplicatedStorage.Shared
local SharedLib = Shared.sharedlib
local numabr = require(SharedLib.numabr)

local CashLeaderboard = Leaderboards.CashLeaderboard
local CashHolders = CashLeaderboard.LeaderboardHolder
local CashGui = CashHolders.SurfaceGui
local CashScroll = CashGui.ScrollingFrame
local CashFirstPlace = CashScroll.First
local CashSecondPlace = CashScroll.Second
local CashThirdPlace = CashScroll.Third
local CashTemplate = CashScroll.Template

local EarnersLeaderboard = Leaderboards.EarnersLeaderboard
local EarnersHolders = EarnersLeaderboard.LeaderboardHolder
local EarnersGui = EarnersHolders.SurfaceGui
local EarnersScroll = EarnersGui.ScrollingFrame
local EarnersFirstPlace = EarnersScroll.First
local EarnersSecondPlace = EarnersScroll.Second
local EarnersThirdPlace = EarnersScroll.Third
local EarnersTemplate = EarnersScroll.Template

local RebirthsLeaderboard = Leaderboards.RebirthsLeaderboard
local RebirthsHolders = RebirthsLeaderboard.LeaderboardHolder
local RebirthsGui = RebirthsHolders.SurfaceGui
local RebirthsScroll = RebirthsGui.ScrollingFrame
local RebirthsFirstPlace = RebirthsScroll.First
local RebirthsSecondPlace = RebirthsScroll.Second
local RebirthsThirdPlace = RebirthsScroll.Third
local RebirthsTemplate = RebirthsScroll.Template

local OrderedDataStores = {
	["Cash"] = CashOrderedDataStore,
	["Earners"] = EarnersOrderedDataStore,
	["Rebirths"] = RebirthsOrderedDataStore,
}

function LeaderboardManager.UpdateCashLeaderboard()
	local success, result = pcall(function()
		return OrderedDataStores.Cash:GetSortedAsync(false, 25)
	end)

	if success then
		for rank, entry in ipairs(result:GetCurrentPage()) do
			if rank == 1 then
				CashFirstPlace.Amount.Text = "$"..numabr.Abbreviate(entry.value).." Cash"
				CashFirstPlace.Player.Text = entry.key
			elseif rank == 2 then
				CashSecondPlace.Amount.Text = "$"..numabr.Abbreviate(entry.value).." Cash"
				CashSecondPlace.Player.Text = entry.key
			elseif rank == 3 then
				CashThirdPlace.Amount.Text = "$"..numabr.Abbreviate(entry.value).." Cash"
				CashThirdPlace.Player.Text = entry.key
			else
				local clone = CashTemplate:Clone()
				clone.Name = entry.key
				clone.Place.Text = rank
				CashTemplate.Visible = true
				clone.Amount.Text = "$"..numabr.Abbreviate(entry.value).." Cash"
				clone.Player.Text = entry.key
				clone.Parent = CashScroll
			end
		end
	else
		warn("Error retrieving data:", result)
	end
end

function LeaderboardManager.UpdateEarnersLeaderboard()
	local success, result = pcall(function()
		return OrderedDataStores.Earners:GetSortedAsync(false, 25)
	end)

	if success then
		for rank, entry in ipairs(result:GetCurrentPage()) do
			local cashPerSecond = entry.value 
			if rank == 1 then
				EarnersFirstPlace.Amount.Text = "$" .. numabr.Abbreviate(cashPerSecond) .. "/s"
				EarnersFirstPlace.Player.Text = entry.key
			elseif rank == 2 then
				EarnersSecondPlace.Amount.Text = "$" .. numabr.Abbreviate(cashPerSecond) .. "/s"
				EarnersSecondPlace.Player.Text = entry.key
			elseif rank == 3 then
				EarnersThirdPlace.Amount.Text = "$" .. numabr.Abbreviate(cashPerSecond) .. "/s"
				EarnersThirdPlace.Player.Text = entry.key
			else
				local clone = EarnersTemplate:Clone()
				clone.Name = entry.key
				clone.Place.Text = rank
				EarnersTemplate.Visible = true
				clone.Amount.Text = "$" .. numabr.Abbreviate(cashPerSecond) .. "/s"
				clone.Player.Text = entry.key
				clone.Parent = EarnersScroll
			end
		end
	else
		warn("Error retrieving data:", result)
	end
end

function LeaderboardManager.UpdateRebirthsLeaderboard()
	local success, result = pcall(function()
		return OrderedDataStores.Rebirths:GetSortedAsync(false, 25)
	end)

	if success then
		for rank, entry in ipairs(result:GetCurrentPage()) do
			local rebirths = entry.value
			if rank == 1 then
				RebirthsFirstPlace.Amount.Text = rebirths .. " Rebirths"
				RebirthsFirstPlace.Player.Text = entry.key
			elseif rank == 2 then
				RebirthsSecondPlace.Amount.Text = rebirths .. " Rebirths"
				RebirthsSecondPlace.Player.Text = entry.key
			elseif rank == 3 then
				RebirthsThirdPlace.Amount.Text = rebirths .. " Rebirths"
				RebirthsThirdPlace.Player.Text = entry.key
			else
				local clone = RebirthsTemplate:Clone()
				clone.Name = entry.key
				clone.Place.Text = rank
				RebirthsTemplate.Visible = true
				clone.Amount.Text = rebirths .. " Rebirths"
				clone.Player.Text = entry.key
				clone.Parent = RebirthsScroll
			end
		end
	else
		warn("Error retrieving data:", result)
	end
end

function LeaderboardManager.UpdateLeaderboards()
	LeaderboardManager.UpdateCashLeaderboard()
	LeaderboardManager.UpdateEarnersLeaderboard()
	LeaderboardManager.UpdateRebirthsLeaderboard()
end

function LeaderboardManager.StartLoop()
	task.spawn(function()
		while true do
			LeaderboardManager.UpdateLeaderboards()
			task.wait(60)
		end
	end)
end

function LeaderboardManager.UpdateOrderedDataStore(Name, Player, Value: number)
	OrderedDataStores[Name]:SetAsync(Player.Name, Value)
end

return LeaderboardManager
