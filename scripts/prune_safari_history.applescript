tell application "Safari" to activate

tell application "System Events"
	tell process "Safari"
		-- Open Clear History menu
		click menu item "Clear History…" of menu 1 of menu bar item "History" of menu bar 1
		
		-- Wait until the sheet appears
		repeat until exists sheet 1 of window 1
			delay 0.1
		end repeat
		
		-- Click "Clear History" button in the sheet
		click button "Clear History" of sheet 1 of window 1
	end tell
end tell

tell application "Safari" to quit
