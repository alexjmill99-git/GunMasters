
--dateTable = {
--05	    year: 2018
--06	    month: 8
--07	    wday: 5 -- the current weekday starting from Sunday
--08	    yday: 235 -- the number of days we are into the year (ranges from 1-365 or 366 if leap year)
--09	    day: 23 -- current day of the month
--10	    hour: 12 -- values from 1-24
--11	    min: 0
--12	    sec: 0
--13	    isdst: true -- is daylight savings on?
--14	}
--15	 
--16	-- Making a table to convert wday to the word format.
--17	local days = {"Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"}
--18	 
--19	-- Now you can simply use the dateTable like a regular table.
--20	local message = string.format("Today is %s and it is d:d right now.", days[dateTable.wday], dateTable.hour, dateTable.min)
--21	 
--22	print(message) --> "Today is Thursday and it is 12:00 right now."


local dateTable = os.date("!*t", os.time())
script.Parent.Text = "New Quests In: "..(23 - dateTable.hour).."h "..(60 - dateTable.min).."m"

while wait(60) do
	local dateTable = os.date("!*t", os.time())
	script.Parent.Text = "New Quests In: "..(23 - dateTable.hour).."h "..(60 - dateTable.min).."m"
end