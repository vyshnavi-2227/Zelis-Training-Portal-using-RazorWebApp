CREATE DATABASE ZelisTrainingDB

USE ZelisTrainingDB

CREATE TABLE Employee (
    EmployeeId INT PRIMARY KEY, 
    EmployeeName VARCHAR(100) NOT NULL,
    EmployeeDesignation VARCHAR(50),
    EmployeeEmail VARCHAR(100),
    EmployeePhone VARCHAR(20)
);

CREATE TABLE Technology (
    TechnologyId INT PRIMARY KEY, 
    TechnologyName VARCHAR(100) NOT NULL,
    Level CHAR CHECK (Level IN ('B', 'I', 'A')),
    Duration INT 
);

CREATE TABLE Trainer (
    TrainerId INT PRIMARY KEY,
    TrainerName VARCHAR(100) NOT NULL,
    Type CHAR CHECK (Type IN ('I', 'E')),
    TrainerEmail VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE Training (
    TrainingId INT PRIMARY KEY, 
    TrainerId INT,
    TechnologyId INT,
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY (TrainerId) REFERENCES Trainer(TrainerId),
    FOREIGN KEY (TechnologyId) REFERENCES Technology(TechnologyId)
);

CREATE TABLE Trainee (
    TrainingId INT,
    EmployeeId INT,
    Status CHAR CHECK (Status IN ('C', 'N')),
    PRIMARY KEY (TrainingId, EmployeeId),
    FOREIGN KEY (TrainingId) REFERENCES Training(TrainingId),
    FOREIGN KEY (EmployeeId) REFERENCES Employee(EmployeeId)
);
