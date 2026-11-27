Automated File Organisation Using Bash

Project Description

This project uses a Bash script to automatically organise files into different folders based on their file extensions.

How It Works

The script asks the user to enter a directory and confirm before organising its files. It sorts files into folders such as Images, Documents, Videos, Audio, Datasets, Scripts and Archives. Files with unknown extensions are placed in the Others folder.

The script also prevents files from being overwritten, counts organised and skipped files, records activities in a log file, and displays the final folder structure.

Files

- "file_organizer.sh" – The Bash script used to organise files.
- "file_organizer.log" – A record of the organisation process.
- "sample_files/" – Sample files used to test the script.

How to Run

1. Open the project folder in Ubuntu.
2. Make the script executable:
   "chmod +x file_organizer.sh"
3. Run the script:
   "./file_organizer.sh"
4. Enter the directory path when prompted and confirm to begin.
