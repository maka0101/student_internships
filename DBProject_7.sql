SELECT s.StudentID, s.FirstName, s.LastName, i.Salary
FROM InternshipDB.Student s
         JOIN InternshipDB.StudentSkills ss ON s.StudentID = ss.StudentID
         JOIN InternshipDB.Skills sk ON ss.SkillID = sk.SkillID
         JOIN InternshipDB.StudentInternship si ON s.StudentID = si.StudentID
         JOIN InternshipDB.Internship i ON si.InternshipID = i.InternshipID
WHERE sk.SkillName = 'Python' AND i.Salary > 140000;

SELECT c.CompanyName, COUNT(i.InternshipID) AS InternshipCount
FROM InternshipDB.Company c
         JOIN InternshipDB.Internship i ON c.CompanyID = i.CompanyID
GROUP BY c.CompanyName
HAVING COUNT(i.InternshipID) > 1
ORDER BY InternshipCount DESC;

WITH RankedStudents AS (
    SELECT
        s.StudentID,
        s.FirstName,
        s.LastName,
        s.AvgScore,
        RANK() OVER (ORDER BY s.AvgScore DESC) AS Rank
    FROM InternshipDB.Student s
)
SELECT rs.*, sk.SkillName
FROM RankedStudents rs
         JOIN InternshipDB.StudentSkills ss ON rs.StudentID = ss.StudentID
         JOIN InternshipDB.Skills sk ON ss.SkillID = sk.SkillID
WHERE rs.Rank <= 3;

SELECT i.InternshipID, i.Profession
FROM InternshipDB.Internship i
WHERE EXISTS (
    SELECT 1
    FROM InternshipDB.InternshipRequirement ir
             JOIN InternshipDB.Requirements r ON ir.RequirementID = r.RequirementID
    WHERE ir.InternshipID = i.InternshipID
      AND r.RequirementText LIKE '%Python%'
);

SELECT
    InternshipID,
    Profession,
    Salary,
    LAG(Salary) OVER (ORDER BY InternshipID) AS PrevSalary,
        Salary - LAG(Salary) OVER (ORDER BY InternshipID) AS Diff
FROM InternshipDB.Internship;

SELECT s.StudentID, s.FirstName, s.LastName
FROM InternshipDB.Student s
         LEFT JOIN InternshipDB.StudentInternship si ON s.StudentID = si.StudentID
WHERE si.StudentInternID IS NULL;

SELECT sk.SkillName, COUNT(ss.StudentID) AS StudentCount
FROM InternshipDB.Skills sk
         JOIN InternshipDB.StudentSkills ss ON sk.SkillID = ss.SkillID
GROUP BY sk.SkillName
HAVING COUNT(ss.StudentID) > 3
ORDER BY StudentCount DESC;

SELECT
    i.InternshipID,
    i.Profession,
    COALESCE(r.RequirementText, 'Требований нет') AS Requirement
FROM InternshipDB.Internship i
         FULL JOIN InternshipDB.InternshipRequirement ir ON i.InternshipID = ir.InternshipID
         FULL JOIN InternshipDB.Requirements r ON ir.RequirementID = r.RequirementID;

SELECT
    Profession,
    ROUND(AVG(Salary), 0) AS AvgSalary,
    MAX(Salary) - MIN(Salary) AS SalaryRange
FROM InternshipDB.Internship
GROUP BY Profession
HAVING AVG(Salary) > 120000;

SELECT StudentID, FirstName, LastName, AvgScore
FROM InternshipDB.Student
ORDER BY AvgScore DESC
    LIMIT 5 OFFSET 5;