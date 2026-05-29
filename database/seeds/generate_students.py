"""
Generate 1000 student INSERT statements and execute them via Docker
"""
import subprocess
import random

first_names_m = ['Aarav','Aditya','Akash','Amit','Anand','Arjun','Ashwin','Bharath','Charan',
    'Deepak','Dinesh','Elan','Farhan','Ganesh','Gopal','Harish','Hari','Ishaan','Jagan',
    'Karthik','Kishore','Krishna','Kiran','Lokesh','Mahesh','Manoj','Mohan','Naveen',
    'Nikhil','Omkar','Pavan','Pradeep','Prasad','Rahul','Raj','Rajesh','Ram','Ravi',
    'Rohit','Sachin','Sanjay','Sathish','Senthil','Shiva','Suresh','Vijay','Vikram',
    'Vinod','Vishal','Vivek','Abhinav','Ajay','Akhil','Arun','Balaji','Dhanush','Gokul',
    'Lakshmanan','Mani','Nandha','Praveen','Ramesh','Shankar','Thilak','Uday','Vignesh','Yuvan']

first_names_f = ['Ananya','Bhavya','Deepika','Divya','Gayathri','Harini','Ishwarya','Janani',
    'Kavitha','Keerthana','Lakshmi','Lavanya','Meena','Nithya','Padma','Pooja','Priya',
    'Ranjitha','Rekha','Sangeetha','Saranya','Shruthi','Sneha','Sowmya','Sridevi','Sudha',
    'Suganya','Swathi','Tamizharasi','Usha','Vanitha','Varsha','Vimala','Yamini','Abinaya',
    'Aishwarya','Akila','Amudha','Archana','Arthi','Bhavani','Chandrika','Dharani','Eswari',
    'Geetha','Hema','Indira','Jothi','Kalpana','Kamala','Kiruthika','Kokila','Malathi','Nirmala']

last_names = ['Kumar','Sharma','Patel','Singh','Reddy','Nair','Pillai','Menon','Iyer','Rao',
    'Gupta','Verma','Joshi','Shah','Mehta','Pandey','Mishra','Tiwari','Das','Bose','Roy',
    'Ghosh','Mukherjee','Chatterjee','Banerjee','Desai','Jain','Agarwal','Malhotra',
    'Krishnan','Subramanian','Venkatesh','Rajan','Narayanan','Sundaram','Murugan',
    'Selvam','Arumugam','Palaniswamy','Ramasamy','Annamalai','Durai','Muthukumar',
    'Natarajan','Palanivel','Rajendran','Shanmugam','Thangavel','Venkatesan','Subramaniam']

depts = {1:'CS', 2:'IT', 3:'ME', 4:'EC'}
semesters = [1,2,3,4,5,6,7,8]
years = {1:2024, 2:2024, 3:2023, 4:2023, 5:2022, 6:2022, 7:2021, 8:2021}

inserts = []
used_rolls = set()
used_emails = set()

# Generate 960 more students (we have 40 already, target 1000)
counter = 0
for dept_id in [1,2,3,4]:
    dept_code = depts[dept_id]
    for sem in [1,2,3,4,5,6,7,8]:
        # ~30 students per dept per semester = 960 total
        for j in range(30):
            counter += 1
            gender = 'Female' if counter % 3 == 0 else 'Male'
            if gender == 'Female':
                fname = first_names_f[counter % len(first_names_f)]
            else:
                fname = first_names_m[counter % len(first_names_m)]
            lname = last_names[counter % len(last_names)]
            
            roll = f"{dept_code}{sem:02d}{j+1:03d}"
            while roll in used_rolls:
                roll = f"{dept_code}{sem:02d}{j+1:03d}X{counter}"
            used_rolls.add(roll)
            
            email = f"{fname.lower()}.{lname.lower()}{counter}@student.edu"
            while email in used_emails:
                email = f"{fname.lower()}.{lname.lower()}{counter}x@student.edu"
            used_emails.add(email)
            
            phone = f"9{counter % 9 + 1}{str(counter).zfill(8)[:8]}"
            year = years[sem]
            dob_year = year - 18
            dob = f"{dob_year}-{(counter%12)+1:02d}-{(counter%28)+1:02d}"
            
            inserts.append(
                f"INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) "
                f"VALUES (seq_student_id.NEXTVAL,'{roll}','{fname}','{lname}',TO_DATE('{dob}','YYYY-MM-DD'),'{gender}','{email}','{phone}',{dept_id},{sem},{year},'active');"
            )

print(f"Generated {len(inserts)} INSERT statements")

# Execute in batches of 50
batch_size = 50
total_batches = len(inserts) // batch_size + 1
success = 0

for b in range(total_batches):
    batch = inserts[b*batch_size:(b+1)*batch_size]
    if not batch:
        continue
    
    sql = '\n'.join(batch) + '\nCOMMIT;\n'
    
    cmd = ['docker', 'exec', '-i', 'university_oracle', 'bash', '-c',
           f'sqlplus -S uni_admin/uni_admin123@localhost:1521/xepdb1']
    
    result = subprocess.run(cmd, input=sql.encode(), capture_output=True, timeout=60)
    output = result.stdout.decode()
    errors = [l for l in output.split('\n') if 'ERROR' in l and 'DUP_VAL' not in l]
    
    rows = output.count('1 row created')
    success += rows
    
    if b % 10 == 0:
        print(f"Batch {b+1}/{total_batches} — {success} inserted so far")

print(f"\nTotal inserted: {success}")
