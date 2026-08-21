# Prayer Times Script

A simple script that displays prayer times.

## Setup

Download the prayerTimes.sh script (preferably somewhere safe) and keep note of its directory
Edit the script and replace the URL with your city from the following website

	[IslamicFinder](https://www.islamicfinder.org/world/)

Change to be made in the line:

	```bash
	times="$(curl -s <url> ...)"
	```
	
Save the changes and exit
	
Give execute permissions to the script and ensure the script runs

	```bash
	chmod u+x /path/to/prayerTimes.sh
	```
	```bash
	/path/to/prayerTimes.sh
	```

Edit your ~/.bashrc file (or equivalent for other shells)

	```bash
	nano ~/.bashrc
	```
Add the following alias in the file

   ```bash
   alias prayertime='/path/to/prayerTimes.sh'
   ```
   
Save the changes and exit
Restart your shell, for bash this is:

	```bash
	source ~/.bashrc
	```	

The script should successfully run now with the command

	```bash
	prayertime
	```
	
