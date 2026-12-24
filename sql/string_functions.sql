-- String functions notes (T-SQL / SQL Server). Made-up data only.

-- CHARINDEX(text_to_find, string [, start_position])  -> position from 1, 0 if not found
SELECT CHARINDEX('@', 'asha@mail.com');   -- 5
SELECT CHARINDEX('z', 'asha@mail.com');   -- 0

-- LEFT(string, n) / RIGHT(string, n) / SUBSTRING(string, start, length)
SELECT LEFT('Hello World', 5);            -- Hello
SELECT RIGHT('Hello World', 5);           -- World
SELECT SUBSTRING('Hello World', 7, 5);    -- World

-- Split an email into username and domain
DECLARE @email VARCHAR(50) = 'asha@mail.com';
SELECT LEFT(@email, CHARINDEX('@', @email) - 1)                          AS username,  -- asha
       SUBSTRING(@email, CHARINDEX('@', @email) + 1, LEN(@email))        AS domain;    -- mail.com

-- Safe version: guard against CHARINDEX = 0
SELECT CASE WHEN CHARINDEX('@', email) > 0
            THEN LEFT(email, CHARINDEX('@', email) - 1)
            ELSE email END AS username
FROM customers;

-- Second occurrence using start_position
DECLARE @s VARCHAR(20) = 'a-b-c';
SELECT CHARINDEX('-', @s, CHARINDEX('-', @s) + 1);   -- 4

-- MySQL equivalents: LOCATE(text, string) or INSTR(string, text); SUBSTRING length is optional
