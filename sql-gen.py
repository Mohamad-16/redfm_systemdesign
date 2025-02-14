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
"SQL/10Media.sql",
"SQL/11Content.sql",
"SQL/12Contest.sql",
"SQL/14File-Pre.sql",
"SQL/14File.sql",
"SQL/15UserPreference.sql"
]
outputfile = "output.sql"
with open(outputfile, 'w') as f:
    f.write('''
DROP SCHEMA IF EXISTS cms CASCADE;
DROP SCHEMA IF EXISTS station CASCADE;
DROP SCHEMA IF EXISTS content CASCADE;
DROP SCHEMA IF EXISTS profile CASCADE;
DROP SCHEMA IF EXISTS contest CASCADE;
DROP SCHEMA IF EXISTS userpreference CASCADE;
DROP SCHEMA IF EXISTS customer CASCADE;
DROP SCHEMA IF EXISTS media CASCADE;
DROP SCHEMA IF EXISTS event CASCADE;
DROP SCHEMA IF EXISTS poll CASCADE;
DROP SCHEMA IF EXISTS show CASCADE;
DROP SCHEMA IF EXISTS master CASCADE;
DROP SCHEMA IF EXISTS file CASCADE;

''')
    for file in files:
        with open(os.path.join(cwd, file), 'r') as f1:
            f.write(f"/* {file} */\n\n")
            f.write(f"BEGIN;\n\n")
            f.write(f1.read())
            f.write("\n\n")
            f.write(f"COMMIT;\n\n")

