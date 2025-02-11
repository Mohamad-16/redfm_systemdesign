import os
cwd = os.getcwd()
files =[
"SQL/01Station.sql",
"SQL/01Station-Post.sql",
"SQL/02Show.sql",
"SQL/03Customer.sql",
"SQL/04CMSUser.sql",
"SQL/05Master.sql",
"SQL/05Master-Post.sql",
"SQL/06Profile.sql",
"SQL/07Event.sql",
"SQL/08Poll.sql",
"SQL/09Engagement.sql",
"SQL/10Media.sql",
"SQL/11Content.sql",
"SQL/12Contest.sql",
"SQL/14File-Pre.sql",
"SQL/14File.sql",
"SQL/15UserPreference.sql"
]
outputfile = "output.sql"
with open(outputfile, 'w') as f:
    for file in files:
        with open(os.path.join(cwd, file), 'r') as f1:
            f.write(f"/* {file} */\n\n")
            f.write(f"BEGIN;\n\n")
            f.write(f1.read())
            f.write("\n\n")
            f.write(f"COMMIT;\n\n")

