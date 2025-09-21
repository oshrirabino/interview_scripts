import os

# get the lines
file_path = "input2.txt"
file = open(file_path, 'r')
lines = file.readlines()
r_count = 0

for lineString in lines[1:]:
    line = lineString.split()
    if line[2] == "Running":
        r_count += 1
    elif line[2] == "CrashLoopBackOff":
        print(f"Process", int(line[4][0]), "is CrashLoopBackOff")
    if int(line[3]) > 1:
        print(line[0])
print ("Running processes: ", r_count)
