CREATE VIEW InternshipDB.ActiveInternships AS
SELECT
    si.StudentInternID,
    s.FirstName || ' ' || s.LastName AS StudentName,
    c.CompanyName,
    i.Profession,
    i.Salary,
    si.Status,
    si.StartDate,
    si.EndDate
FROM
    InternshipDB.StudentInternship si
        JOIN InternshipDB.Student s ON si.StudentID = s.StudentID
        JOIN InternshipDB.Internship i ON si.InternshipID = i.InternshipID
        JOIN InternshipDB.Company c ON i.CompanyID = c.CompanyID
WHERE
    si.Status = 'В процессе';

CREATE VIEW InternshipDB.StudentSkillMatches AS
SELECT
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    sk.SkillName AS AcquiredSkill,
    r.RequirementText AS InternshipRequirement,
    CASE
        WHEN r.RequirementText ILIKE '%' || sk.SkillName || '%' THEN 'Да'
        ELSE 'Нет'
        END AS IsMatch
FROM
    InternshipDB.Student st
        JOIN InternshipDB.StudentSkills ss ON st.StudentID = ss.StudentID
        JOIN InternshipDB.Skills sk ON ss.SkillID = sk.SkillID
        CROSS JOIN InternshipDB.Requirements r;