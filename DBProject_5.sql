CREATE SCHEMA IF NOT EXISTS InternshipDB;

CREATE TYPE STATUS AS ENUM ('В процессе', 'Завершена', 'Отменена');


CREATE TABLE InternshipDB.Company (
                         CompanyID SERIAL PRIMARY KEY,
                         CompanyName VARCHAR(200) NOT NULL
);

CREATE TABLE InternshipDB.Skills (
                        SkillID SERIAL PRIMARY KEY,
                        SkillName VARCHAR(200) NOT NULL UNIQUE
);

CREATE TABLE InternshipDB.Requirements (
                              RequirementID SERIAL PRIMARY KEY,
                              RequirementText VARCHAR(200) NOT NULL
);

CREATE TABLE InternshipDB.Student (
                         StudentID SERIAL PRIMARY KEY,
                         FirstName VARCHAR(200) NOT NULL,
                         LastName VARCHAR(200) NOT NULL,
                         AvgScore DECIMAL(3,1) CHECK (AvgScore BETWEEN 0 AND 10)
);

CREATE TABLE InternshipDB.Internship (
                            InternshipID SERIAL PRIMARY KEY,
                            CompanyID INT NOT NULL,
                            Profession VARCHAR(200) NOT NULL,
                            Salary INT CHECK (Salary > 0),
                            FOREIGN KEY (CompanyID) REFERENCES InternshipDB.Company(CompanyID)
);

CREATE TABLE InternshipDB.StudentSkills (
                               StudentSkillID SERIAL PRIMARY KEY,
                               StudentID INT NOT NULL,
                               SkillID INT NOT NULL,
                               FOREIGN KEY (StudentID) REFERENCES InternshipDB.Student(StudentID),
                               FOREIGN KEY (SkillID) REFERENCES InternshipDB.Skills(SkillID),
);

CREATE TABLE InternshipDB.StudentInternship (
                                   StudentInternID SERIAL PRIMARY KEY,
                                   StudentID INT NOT NULL,
                                   InternshipID INT NOT NULL,
                                   Status STATUS NOT NULL,
                                   StartDate DATE NOT NULL,
                                   EndDate DATE NOT NULL,
                                   FOREIGN KEY (StudentID) REFERENCES InternshipDB.Student(StudentID),
                                   FOREIGN KEY (InternshipID) REFERENCES InternshipDB.Internship(InternshipID)
);

CREATE TABLE InternshipDB.InternshipRequirement (
                                       ReqInternID SERIAL PRIMARY KEY,
                                       InternshipID INT NOT NULL,
                                       RequirementID INT NOT NULL,
                                       FOREIGN KEY (InternshipID) REFERENCES InternshipDB.Internship(InternshipID),
                                       FOREIGN KEY (RequirementID) REFERENCES InternshipDB.Requirements(RequirementID)
);
