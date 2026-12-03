DROP DATABASE IF EXISTS insurance_db;
CREATE DATABASE insurance_db;
USE insurance_db;

-- CLIENT table
CREATE TABLE CLIENT (
    clientID        INT          NOT NULL AUTO_INCREMENT,
    client_name     VARCHAR(55)  NOT NULL,
    client_address  VARCHAR(55)  NOT NULL,
    client_age      INT          NOT NULL,
    PRIMARY KEY (clientID)
) ENGINE=InnoDB;

-- POLICY table
CREATE TABLE POLICY (
    policyID      INT           NOT NULL AUTO_INCREMENT,
    policyType    VARCHAR(55)   NOT NULL,
    policyTerm    VARCHAR(45)   NOT NULL,
    policyLimits  VARCHAR(100)  NOT NULL,
    PRIMARY KEY (policyID)
) ENGINE=InnoDB;

-- POLICY_LIST junction table (identifying relationships:
-- both foreign keys are part of the composite primary key)
CREATE TABLE POLICY_LIST (
    CLIENT_clientID  INT NOT NULL,
    POLICY_policyID  INT NOT NULL,
    PRIMARY KEY (CLIENT_clientID, POLICY_policyID),
    INDEX idx_policylist_policy (POLICY_policyID),
    CONSTRAINT fk_policylist_client
        FOREIGN KEY (CLIENT_clientID)
        REFERENCES CLIENT (clientID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_policylist_policy
        FOREIGN KEY (POLICY_policyID)
        REFERENCES POLICY (policyID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;

SELECT clientID, client_name, client_address, client_age
FROM CLIENT;
 
 INSERT INTO CLIENT (client_name, client_address, client_age) VALUES
('James Clark',      '1001 Plymouth Ave',      38),
('Leah Nicole',      '2401 Chicago Ave. #212', 36),
('Silas Alexander',  '5012 Humboldt Lane',     22),
('Noah Charles',     '501 College Ave.',       25),
('Chris Isaac',      '228 e, 149th st.',       37),
('Noah Charles',     '501 College Ave.',       25),
('Brittney Owens',   '321 Thursday Ave.',      42),
('Kurt Douglas',     '123 Mt. Glenwood',       58),
('Areta Farries',    '789 Touy Ave.',          62),
('Jessica Daniel',   '698 Featherstone',       47),
('Gary Moore',       '698 Featherstone',       48),
('Elnora Daniel',    '698 Featherstone',       61),
('Daniel Moore',     '698 Featherstone',       22),
('Cheryl Pearson',   '228 e, 149th st.',       67);

UPDATE CLIENT
SET client_name = 'Chris Pearson'
WHERE clientID = 5;

SELECT *
FROM POLICY
WHERE policyType = 'Home';

INSERT INTO POLICY (policyType, policyTerm, policyLimits) VALUES
('Home', 'yearly',  '100000'),
('Home', 'yearly',  '250000'),
('Home', 'yearly',  '500000'),
('Home', 'yearly',  '1000000'),
('Home', '6-month', '100000'),
('Home', '6-month', '250000'),
('Home', '6-month', '500000'),
('Home', '6-month', '1000000');

SELECT *
FROM POLICY
WHERE policyTerm = 'yearly';

INSERT INTO POLICY (policyType, policyTerm, policyLimits) VALUES
('Car', 'yearly', '60000'),
('Car', 'yearly', '120000');

SELECT client_name, client_address, client_age
FROM CLIENT
ORDER BY client_age DESC, clientID ASC;

SELECT AVG(client_age) AS `Average Age`
FROM CLIENT;

SELECT client_name, client_age
FROM CLIENT
WHERE client_age BETWEEN 22 AND 40;

SELECT *
FROM POLICY
WHERE policyType = 'Home'
  AND CAST(policyLimits AS UNSIGNED) <= 250000;

SELECT client_name, client_address
FROM CLIENT
WHERE client_address LIKE '%Featherstone%'
ORDER BY client_age ASC;

SELECT client_name, client_address, client_age
FROM CLIENT
WHERE client_age >= 35
  AND client_address LIKE '%8%';

SELECT COUNT(*) AS 'Total Count'
FROM POLICY;

INSERT INTO POLICY (policyType, policyTerm, policyLimits) VALUES
('Car', '6-month', '60000'),
('Car', '6-month', '120000');

SELECT policyType, COUNT(*) AS 'Count of Policies'
FROM POLICY
GROUP BY policyType; 

SELECT MIN(client_age) AS 'Young Client',
	MAX(client_age) AS 'Oldest Client'
FROM CLIENT;

SELECT c.clientID, c.client_name, c.client_address, c.client_age,
       pl.CLIENT_clientID, pl.POLICY_policyID
FROM CLIENT c
INNER JOIN POLICY_LIST pl ON c.clientID = pl.CLIENT_clientID
INNER JOIN POLICY p ON p.policyID = pl.POLICY_policyID
WHERE p.policyType = 'Home';

INSERT INTO POLICY_LIST (CLIENT_clientID, POLICY_policyID) VALUES
(1, 8),
(3, 8),
(2, 1),
(2, 4),
(5, 4),
(8, 5),
(9, 1),
(11, 7),
(13, 1),
(14, 6);

SELECT c.clientID, c.client_name, c.client_address, c.client_age,
       pl.CLIENT_clientID, pl.POLICY_policyID
FROM CLIENT c
INNER JOIN POLICY_LIST pl ON c.clientID = pl.CLIENT_clientID
WHERE c.clientID = 2;