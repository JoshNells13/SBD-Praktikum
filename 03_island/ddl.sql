CREATE DATABASE island;

use island;

CREATE TABLE Village (
    villageid INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    chief INT
);

CREATE TABLE Inhabitant (
    personid INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    villageid INT,
    gender VARCHAR(10),
    job VARCHAR(50),
    gold INT DEFAULT 0,
    state VARCHAR(50),
    CONSTRAINT fk_inhabitant_village FOREIGN KEY (villageid) REFERENCES Village (villageid)
);

ALTER TABLE Village
ADD CONSTRAINT fk_village_chief FOREIGN KEY (chief) REFERENCES Inhabitant (personid);

CREATE TABLE Item (
    item VARCHAR(100) PRIMARY KEY,
    owner INT,
    CONSTRAINT fk_item_owner FOREIGN KEY (owner) REFERENCES Inhabitant (personid)
);

 