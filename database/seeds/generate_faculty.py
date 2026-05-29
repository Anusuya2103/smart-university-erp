"""Generate and insert 52 more faculty members across 4 departments"""
import subprocess

# CS Dept (dept_id=1) - 13 more
cs_faculty = [
    ('EMP209','Priya','Krishnamurthy','priya.k@university.edu','9444002001',1,'Associate Professor',92000,'2016-07-01'),
    ('EMP210','Suresh','Babu','suresh.b@university.edu','9444002002',1,'Assistant Professor',68000,'2019-08-01'),
    ('EMP211','Meena','Sundaram','meena.s@university.edu','9444002003',1,'Assistant Professor',65000,'2020-06-15'),
    ('EMP212','Karthikeyan','Rajan','karthik.r@university.edu','9444002004',1,'Associate Professor',88000,'2017-09-01'),
    ('EMP213','Lavanya','Natarajan','lavanya.n@university.edu','9444002005',1,'Assistant Professor',62000,'2021-07-01'),
    ('EMP214','Senthil','Murugan','senthil.m@university.edu','9444002006',1,'Professor',118000,'2012-06-01'),
    ('EMP215','Geetha','Ramasamy','geetha.r@university.edu','9444002007',1,'Associate Professor',85000,'2018-01-15'),
    ('EMP216','Vignesh','Palaniswamy','vignesh.p@university.edu','9444002008',1,'Assistant Professor',60000,'2022-07-01'),
    ('EMP217','Saranya','Annamalai','saranya.a@university.edu','9444002009',1,'Assistant Professor',63000,'2021-01-10'),
    ('EMP218','Balamurugan','Durai','bala.d@university.edu','9444002010',1,'Associate Professor',90000,'2015-08-01'),
    ('EMP219','Nithya','Shanmugam','nithya.s@university.edu','9444002011',1,'Assistant Professor',61000,'2022-01-05'),
    ('EMP220','Ramesh','Thangavel','ramesh.t@university.edu','9444002012',1,'Professor',112000,'2013-07-01'),
    ('EMP221','Kavya','Venkatesan','kavya.v@university.edu','9444002013',1,'Assistant Professor',64000,'2020-12-01'),
]

# IT Dept (dept_id=2) - 13 more
it_faculty = [
    ('EMP222','Prakash','Subramaniam','prakash.s@university.edu','9444002014',2,'Professor',115000,'2014-06-01'),
    ('EMP223','Revathi','Krishnan','revathi.k@university.edu','9444002015',2,'Associate Professor',87000,'2017-07-01'),
    ('EMP224','Selvam','Arumugam','selvam.a@university.edu','9444002016',2,'Assistant Professor',66000,'2019-09-01'),
    ('EMP225','Usha','Venkataraman','usha.v@university.edu','9444002017',2,'Associate Professor',89000,'2016-08-01'),
    ('EMP226','Dinesh','Palanivel','dinesh.p@university.edu','9444002018',2,'Assistant Professor',63000,'2021-06-15'),
    ('EMP227','Malathi','Rajendran','malathi.r@university.edu','9444002019',2,'Professor',110000,'2013-01-01'),
    ('EMP228','Gopal','Muthukumar','gopal.m@university.edu','9444002020',2,'Assistant Professor',67000,'2020-07-01'),
    ('EMP229','Suganya','Natarajan','suganya.n@university.edu','9444002021',2,'Associate Professor',86000,'2018-06-01'),
    ('EMP230','Harish','Sundaram','harish.s@university.edu','9444002022',2,'Assistant Professor',62000,'2022-06-01'),
    ('EMP231','Padma','Rajan','padma.r@university.edu','9444002023',2,'Associate Professor',91000,'2015-07-01'),
    ('EMP232','Vijayakumar','Murugan','vijay.m@university.edu','9444002024',2,'Professor',116000,'2011-08-01'),
    ('EMP233','Swathi','Durai','swathi.d@university.edu','9444002025',2,'Assistant Professor',64000,'2021-12-01'),
    ('EMP234','Narayanan','Pillai','narayan.p@university.edu','9444002026',2,'Associate Professor',88000,'2017-01-15'),
]

# ME Dept (dept_id=3) - 13 more
me_faculty = [
    ('EMP235','Anbazhagan','Ramasamy','anba.r@university.edu','9444002027',3,'Professor',113000,'2012-07-01'),
    ('EMP236','Preethi','Shanmugam','preethi.s@university.edu','9444002028',3,'Associate Professor',84000,'2018-08-01'),
    ('EMP237','Murugesan','Thangavel','muruge.t@university.edu','9444002029',3,'Assistant Professor',65000,'2020-06-01'),
    ('EMP238','Kamala','Venkatesan','kamala.v@university.edu','9444002030',3,'Associate Professor',87000,'2016-09-01'),
    ('EMP239','Sugumar','Arumugam','sugumar.a@university.edu','9444002031',3,'Assistant Professor',63000,'2021-07-15'),
    ('EMP240','Vasantha','Krishnamurthy','vasantha.k@university.edu','9444002032',3,'Professor',117000,'2010-06-01'),
    ('EMP241','Eswaran','Palanivel','eswaran.p@university.edu','9444002033',3,'Associate Professor',89000,'2015-08-01'),
    ('EMP242','Gowri','Natarajan','gowri.n@university.edu','9444002034',3,'Assistant Professor',61000,'2022-07-01'),
    ('EMP243','Palaniappan','Durai','palani.d@university.edu','9444002035',3,'Professor',114000,'2013-06-01'),
    ('EMP244','Saroja','Murugan','saroja.m@university.edu','9444002036',3,'Associate Professor',86000,'2017-07-01'),
    ('EMP245','Thirumalai','Rajan','thirumalai.r@university.edu','9444002037',3,'Assistant Professor',64000,'2020-01-10'),
    ('EMP246','Meenakshi','Sundaram','meenakshi.s@university.edu','9444002038',3,'Associate Professor',90000,'2016-01-15'),
    ('EMP247','Baskaran','Krishnan','baskaran.k@university.edu','9444002039',3,'Assistant Professor',62000,'2021-08-01'),
]

# EC Dept (dept_id=4) - 13 more
ec_faculty = [
    ('EMP248','Chandrasekaran','Pillai','chandra.p@university.edu','9444002040',4,'Professor',116000,'2011-07-01'),
    ('EMP249','Vijayalakshmi','Iyer','vijaya.i@university.edu','9444002041',4,'Associate Professor',88000,'2016-08-01'),
    ('EMP250','Murugeswaran','Rao','muruge.r@university.edu','9444002042',4,'Assistant Professor',66000,'2019-07-01'),
    ('EMP251','Kalaivani','Gupta','kalai.g@university.edu','9444002043',4,'Associate Professor',85000,'2017-09-01'),
    ('EMP252','Subramanian','Verma','subra.v@university.edu','9444002044',4,'Professor',112000,'2013-06-01'),
    ('EMP253','Rajalakshmi','Joshi','raja.j@university.edu','9444002045',4,'Assistant Professor',63000,'2021-06-01'),
    ('EMP254','Venkataraman','Shah','venkat.s@university.edu','9444002046',4,'Associate Professor',87000,'2018-07-01'),
    ('EMP255','Tamilselvi','Mehta','tamil.m@university.edu','9444002047',4,'Assistant Professor',61000,'2022-06-15'),
    ('EMP256','Krishnamurthy','Pandey','krishna.p@university.edu','9444002048',4,'Professor',115000,'2012-08-01'),
    ('EMP257','Saraswathi','Mishra','saras.m@university.edu','9444002049',4,'Associate Professor',89000,'2015-07-01'),
    ('EMP258','Annamalai','Tiwari','anna.t@university.edu','9444002050',4,'Assistant Professor',64000,'2020-08-01'),
    ('EMP259','Ponmalar','Das','ponmalar.d@university.edu','9444002051',4,'Associate Professor',86000,'2017-06-01'),
    ('EMP260','Sivasubramanian','Bose','siva.b@university.edu','9444002052',4,'Professor',118000,'2010-07-01'),
]

all_faculty = cs_faculty + it_faculty + me_faculty + ec_faculty

# Build SQL
sql_lines = ['SET DEFINE OFF']
for f in all_faculty:
    emp_id, fname, lname, email, phone, dept, desig, salary, jdate = f
    sql_lines.append(
        f"INSERT INTO faculty (faculty_id,employee_id,first_name,last_name,email,phone,dept_id,designation,salary,join_date,status) "
        f"VALUES (seq_faculty_id.NEXTVAL,'{emp_id}','{fname}','{lname}','{email}','{phone}',{dept},'{desig}',{salary},TO_DATE('{jdate}','YYYY-MM-DD'),'active');"
    )
sql_lines.append("COMMIT;")
sql_lines.append("SELECT 'Faculty: '||COUNT(*) FROM faculty;")
sql_lines.append("EXIT;")

sql = '\n'.join(sql_lines)

cmd = ['docker', 'exec', '-i', 'university_oracle', 'bash', '-c',
       'sqlplus -S uni_admin/uni_admin123@localhost:1521/xepdb1']
result = subprocess.run(cmd, input=sql.encode(), capture_output=True, timeout=60)
output = result.stdout.decode()
rows = output.count('1 row created')
print(f"Inserted: {rows} faculty")
# Print last few lines
for line in output.split('\n')[-10:]:
    if line.strip():
        print(line)
