MERGE INTO GIT_CLASS_DB.LAB.EMPLOYEES T
USING (
    SELECT
        COLUMN1 AS EMP_ID,
        COLUMN2 AS EMP_NAME,
        COLUMN3 AS DEPARTMENT,
        COLUMN4 AS SALARY
    FROM VALUES
        (101, 'Rahul', 'IT', 60000),
        (102, 'Priya', 'HR', 45000),
        (103, 'Amit', 'IT', 80000),
        (104, 'Sneha', 'Finance', 55000),
        (105, 'Neha', 'HR', 50000)
) S
ON T.EMP_ID = S.EMP_ID

WHEN MATCHED THEN
    UPDATE SET
        T.EMP_NAME = S.EMP_NAME,
        T.DEPARTMENT = S.DEPARTMENT,
        T.SALARY = S.SALARY

WHEN NOT MATCHED THEN
    INSERT (
        EMP_ID,
        EMP_NAME,
        DEPARTMENT,
        SALARY
    )
    VALUES (
        S.EMP_ID,
        S.EMP_NAME,
        S.DEPARTMENT,
        S.SALARY
    );