# Lab 3: SQL Queries
 
Each section shows the question, the SQL, the expected output image, and my result grid screenshot beneath it.
 
The full script (DDL, data and queries) is in [`lab3.sql`](lab3.sql).
 
## Deliverable 1: Database Schema
 
Database `insurance_db` with CLIENT, POLICY and POLICY_LIST. All columns are `NOT NULL`, `clientID` and `policyID` auto increment, and both POLICY_LIST foreign keys use `ON DELETE CASCADE` / `ON UPDATE CASCADE`.
 
```sql
DROP DATABASE IF EXISTS insurance_db;
CREATE DATABASE insurance_db;
USE insurance_db;
 
CREATE TABLE CLIENT (
    clientID        INT          NOT NULL AUTO_INCREMENT,
    client_name     VARCHAR(55)  NOT NULL,
    client_address  VARCHAR(55)  NOT NULL,
    client_age      INT          NOT NULL,
    PRIMARY KEY (clientID)
) ENGINE=InnoDB;
 
CREATE TABLE POLICY (
    policyID      INT           NOT NULL AUTO_INCREMENT,
    policyType    VARCHAR(55)   NOT NULL,
    policyTerm    VARCHAR(45)   NOT NULL,
    policyLimits  VARCHAR(100)  NOT NULL,
    PRIMARY KEY (policyID)
) ENGINE=InnoDB;
 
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
```
