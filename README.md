# A simple script that displays prayertimes

# Setup

	Download the prayerTimes.sh script (preferably somewhere safe) and keep note of its directory
	Edit the script and replace the URL with your city from the following website
		https://www.islamicfinder.org/world/
	Change to be made in the line:
	times="$(curl -s <url> ...)"
	Save the changes and exit

	Give execute permissions to the script and ensure the script runs
		$ chmod u+x /path/to/prayerTimes.sh
		$ /path/to/prayerTime.sh
	
	Edit your ~/.bashrc file (or equivalent for other shells)
	Add the following in the file
		alias prayertime='/path/to/prayerTimes.sh'

	Save the changes and exit
	Restart your shell, for bash this is:
		$ source ~/.bashrc
		
	The script should successfully run now with the command
		$ prayertime
