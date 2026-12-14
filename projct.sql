-- ==========================================
-- CAMPUS EVENT MANAGEMENT SYSTEM
-- DBMS PROJECT
-- ==========================================

-- SECTION 1: DATABASE CREATION

CREATE DATABASE IF NOT EXISTS CampusEventDB;
USE CampusEventDB;


-- ==========================================
-- SECTION 2: CREATE ALL TABLES
-- ==========================================

-- TABLE 1: STUDENT

CREATE TABLE IF NOT EXISTS Student (
    StudentID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(254) NOT NULL UNIQUE,
    Phone VARCHAR(20),
    Department VARCHAR(100),
    YearOfStudy TINYINT UNSIGNED,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',
    CHECK (Status IN ('Active','Inactive'))
) ENGINE=InnoDB;


-- TABLE 2: STAFF

CREATE TABLE IF NOT EXISTS Staff (
    StaffID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(254) NOT NULL UNIQUE,
    Phone VARCHAR(20),
    Department VARCHAR(100),
    Designation VARCHAR(100),
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',
    CHECK (Status IN ('Active','Inactive'))
) ENGINE=InnoDB;


-- TABLE 3: CLUB

CREATE TABLE IF NOT EXISTS Club (
    ClubID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    ClubName VARCHAR(120) NOT NULL UNIQUE,
    Description VARCHAR(500),
    Department VARCHAR(100),
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',
    CHECK (Status IN ('Active','Inactive'))
) ENGINE=InnoDB;


-- TABLE 4: EVENT CATEGORY

CREATE TABLE IF NOT EXISTS Event_Category (
    CategoryID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL UNIQUE,
    Description VARCHAR(255)
) ENGINE=InnoDB;


-- TABLE 5: VENUE

CREATE TABLE IF NOT EXISTS Venue (
    VenueID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    VenueName VARCHAR(120) NOT NULL,
    Building VARCHAR(100) NOT NULL,
    Floor VARCHAR(30),
    Room VARCHAR(30),
    Capacity INT UNSIGNED NOT NULL,
    VenueType VARCHAR(50),
    Status VARCHAR(20) NOT NULL DEFAULT 'Available',
    CHECK (Capacity > 0),
    CHECK (Status IN ('Available','Unavailable'))
) ENGINE=InnoDB;


-- TABLE 6: EVENT

CREATE TABLE IF NOT EXISTS Event (
    EventID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(180) NOT NULL,
    Description TEXT,
    EventDate DATE NOT NULL,
    StartTime TIME NOT NULL,
    EndTime TIME NOT NULL,
    Capacity INT UNSIGNED NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Draft',
    CategoryID INT UNSIGNED NOT NULL,
    ClubID INT UNSIGNED,
    FOREIGN KEY (CategoryID)
        REFERENCES Event_Category(CategoryID),
    FOREIGN KEY (ClubID)
        REFERENCES Club(ClubID),
    CHECK (Capacity > 0),
    CHECK (EndTime > StartTime),
    CHECK (Status IN
        ('Draft','Published','Ongoing','Completed','Cancelled'))
) ENGINE=InnoDB;


-- TABLE 7: EVENT SESSION

CREATE TABLE IF NOT EXISTS Event_Session (
    EventID INT UNSIGNED NOT NULL,
    SessionNo SMALLINT UNSIGNED NOT NULL,
    SessionTitle VARCHAR(180) NOT NULL,
    SessionDate DATE NOT NULL,
    StartTime TIME NOT NULL,
    EndTime TIME NOT NULL,
    SessionType VARCHAR(50),
    VenueID INT UNSIGNED NOT NULL,
    PRIMARY KEY (EventID, SessionNo),
    FOREIGN KEY (EventID)
        REFERENCES Event(EventID),
    FOREIGN KEY (VenueID)
        REFERENCES Venue(VenueID),
    CHECK (EndTime > StartTime)
) ENGINE=InnoDB;


-- TABLE 8: REGISTRATION

CREATE TABLE IF NOT EXISTS Registration (
    RegistrationID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    StudentID INT UNSIGNED NOT NULL,
    EventID INT UNSIGNED NOT NULL,
    RegisteredAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    RegistrationStatus VARCHAR(20) NOT NULL DEFAULT 'Registered',
    TicketType VARCHAR(40),
    FOREIGN KEY (StudentID)
        REFERENCES Student(StudentID),
    FOREIGN KEY (EventID)
        REFERENCES Event(EventID),
    UNIQUE (StudentID, EventID),
    CHECK (RegistrationStatus IN
        ('Registered','Waitlisted','Cancelled','Attended'))
) ENGINE=InnoDB;


-- TABLE 9: ATTENDANCE

CREATE TABLE IF NOT EXISTS Attendance (
    AttendanceID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    RegistrationID INT UNSIGNED NOT NULL UNIQUE,
    CheckInTime DATETIME,
    AttendanceStatus VARCHAR(20) NOT NULL DEFAULT 'Present',
    FOREIGN KEY (RegistrationID)
        REFERENCES Registration(RegistrationID),
    CHECK (AttendanceStatus IN ('Present','Absent','Late'))
) ENGINE=InnoDB;


-- TABLE 10: FEEDBACK

CREATE TABLE IF NOT EXISTS Feedback (
    FeedbackID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    EventID INT UNSIGNED NOT NULL,
    StudentID INT UNSIGNED NOT NULL,
    Rating TINYINT UNSIGNED NOT NULL,
    Comments VARCHAR(1000),
    SubmittedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (EventID)
        REFERENCES Event(EventID),
    FOREIGN KEY (StudentID)
        REFERENCES Student(StudentID),
    CHECK (Rating BETWEEN 1 AND 5)
) ENGINE=InnoDB;


-- TABLE 11: CLUB MEMBERSHIP

CREATE TABLE IF NOT EXISTS Club_Membership (
    StudentID INT UNSIGNED NOT NULL,
    ClubID INT UNSIGNED NOT NULL,
    JoinedOn DATE NOT NULL,
    MemberRole VARCHAR(50) NOT NULL DEFAULT 'Member',
    MembershipStatus VARCHAR(20) NOT NULL DEFAULT 'Active',
    PRIMARY KEY (StudentID, ClubID),
    FOREIGN KEY (StudentID)
        REFERENCES Student(StudentID),
    FOREIGN KEY (ClubID)
        REFERENCES Club(ClubID),
    CHECK (MembershipStatus IN ('Active','Inactive'))
) ENGINE=InnoDB;


-- TABLE 12: ORGANIZER ASSIGNMENT

CREATE TABLE IF NOT EXISTS Organizer_Assignment (
    AssignmentID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    StaffID INT UNSIGNED NOT NULL,
    EventID INT UNSIGNED NOT NULL,
    AssignedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Role VARCHAR(80) NOT NULL,
    AssignmentStatus VARCHAR(20) NOT NULL DEFAULT 'Assigned',
    FOREIGN KEY (StaffID)
        REFERENCES Staff(StaffID),
    FOREIGN KEY (EventID)
        REFERENCES Event(EventID),
    UNIQUE (StaffID, EventID),
    CHECK (AssignmentStatus IN
        ('Assigned','Active','Completed','Cancelled'))
) ENGINE=InnoDB;


-- TABLE 13: EVENT TAG

CREATE TABLE IF NOT EXISTS Event_Tag (
    EventID INT UNSIGNED NOT NULL,
    Tag VARCHAR(60) NOT NULL,
    PRIMARY KEY (EventID, Tag),
    FOREIGN KEY (EventID)
        REFERENCES Event(EventID)
) ENGINE=InnoDB;


-- TABLE 14: EVENT STATUS AUDIT (PHASE 4)

CREATE TABLE IF NOT EXISTS Event_Status_Audit (
    AuditID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    EventID INT UNSIGNED NOT NULL,
    OldStatus VARCHAR(20) NOT NULL,
    NewStatus VARCHAR(20) NOT NULL,
    ChangedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ChangedBy VARCHAR(288) NOT NULL,
    FOREIGN KEY (EventID)
        REFERENCES Event(EventID)
) ENGINE=InnoDB;


-- ==========================================
-- SECTION 3: INSERT SAMPLE DATA
-- RUN THIS SECTION ONLY ONCE
-- ==========================================

INSERT INTO Student
(StudentID, Name, Email, Phone, Department, YearOfStudy, Status)
VALUES
(1, 'Rohan Verma', 'rohan@college.edu',
 '9876501001', 'Computer Science', 2, 'Active'),

(2, 'Ananya Sharma', 'ananya@college.edu',
 NULL, 'Computer Science', 2, 'Active'),

(3, 'Kabir Singh', 'kabir@college.edu',
 NULL, 'Computer Science', 2, 'Active');


INSERT INTO Staff
(StaffID, Name, Email, Phone, Department, Designation, Status)
VALUES
(1, 'Dr. Meera Kapoor', 'meera@college.edu',
 '9876501002', 'Computer Science',
 'Faculty Coordinator', 'Active');


INSERT INTO Club
(ClubID, ClubName, Description, Department, Status)
VALUES
(1, 'Tech Society', 'Technology and innovation club',
 'Computer Science', 'Active');


INSERT INTO Event_Category
(CategoryID, CategoryName, Description)
VALUES
(1, 'Technical', 'Technical workshops and competitions');


INSERT INTO Venue
(VenueID, VenueName, Building, Floor, Room,
 Capacity, VenueType, Status)
VALUES
(1, 'Auditorium', 'Main Block', 'Ground',
 'A-01', 500, 'Auditorium', 'Available');


INSERT INTO Event
(EventID, Title, Description, EventDate,
 StartTime, EndTime, Capacity, Status, CategoryID, ClubID)
VALUES
(1, 'AI Innovation Day', 'Campus AI showcase',
 '2026-12-05', '10:00:00', '16:00:00',
 300, 'Published', 1, 1),

(2, 'Coding Lab', 'Coding practice event',
 '2026-12-05', '11:30:00', '12:30:00',
 1, 'Published', 1, 1);


INSERT INTO Event_Session
(EventID, SessionNo, SessionTitle, SessionDate,
 StartTime, EndTime, SessionType, VenueID)
VALUES
(1, 1, 'Opening and Keynote', '2026-12-05',
 '10:00:00', '11:00:00', 'Keynote', 1),

(2, 1, 'Coding Practice', '2026-12-05',
 '11:30:00', '12:30:00', 'Workshop', 1);


INSERT INTO Registration
(RegistrationID, StudentID, EventID,
 RegistrationStatus, TicketType)
VALUES
(1, 1, 1, 'Registered', 'Student'),
(2, 2, 2, 'Registered', 'Student');


INSERT INTO Attendance
(AttendanceID, RegistrationID, CheckInTime, AttendanceStatus)
VALUES
(1, 1, '2026-12-05 09:50:00', 'Present'),
(2, 2, '2026-12-05 11:25:00', 'Present');


INSERT INTO Feedback
(FeedbackID, EventID, StudentID, Rating, Comments)
VALUES
(1, 1, 1, 5, 'Well organized and informative.');


INSERT INTO Club_Membership
(StudentID, ClubID, JoinedOn, MemberRole, MembershipStatus)
VALUES
(1, 1, '2026-01-10', 'Member', 'Active');


INSERT INTO Organizer_Assignment
(AssignmentID, StaffID, EventID, Role, AssignmentStatus)
VALUES
(1, 1, 1, 'Faculty Coordinator', 'Assigned');


INSERT INTO Event_Tag (EventID, Tag)
VALUES (1, 'Artificial Intelligence');


-- ==========================================
-- SECTION 4: BASIC SQL QUERIES
-- ==========================================

SHOW TABLES;

SELECT * FROM Student;
SELECT * FROM Event;
SELECT * FROM Registration;
SELECT * FROM Attendance;
SELECT * FROM Venue;
SELECT * FROM Feedback;


-- JOIN 1: STUDENT AND EVENT REGISTRATION

SELECT s.Name, e.Title, r.RegistrationStatus
FROM Student s
JOIN Registration r
ON s.StudentID = r.StudentID
JOIN Event e
ON r.EventID = e.EventID;


-- JOIN 2: EVENT AND CATEGORY

SELECT e.Title, c.CategoryName
FROM Event e
JOIN Event_Category c
ON e.CategoryID = c.CategoryID;


-- JOIN 3: EVENT AND VENUE

SELECT e.Title, es.SessionTitle, v.VenueName
FROM Event e
JOIN Event_Session es
ON e.EventID = es.EventID
JOIN Venue v
ON es.VenueID = v.VenueID;


-- JOIN 4: STUDENT ATTENDANCE

SELECT s.Name, e.Title, a.AttendanceStatus
FROM Student s
JOIN Registration r
ON s.StudentID = r.StudentID
JOIN Event e
ON r.EventID = e.EventID
JOIN Attendance a
ON r.RegistrationID = a.RegistrationID;


-- JOIN 5: STAFF ORGANIZER

SELECT s.Name, e.Title, o.Role
FROM Staff s
JOIN Organizer_Assignment o
ON s.StaffID = o.StaffID
JOIN Event e
ON o.EventID = e.EventID;


-- GROUP BY: TOTAL REGISTRATIONS PER EVENT

SELECT e.Title,
       COUNT(r.RegistrationID) AS Total_Registrations
FROM Event e
LEFT JOIN Registration r
ON e.EventID = r.EventID
GROUP BY e.EventID, e.Title;


-- NORMALIZATION AND UNIQUE KEY VERIFICATION

SELECT Email, COUNT(*)
FROM Student
GROUP BY Email
HAVING COUNT(*) > 1;

SELECT StudentID, EventID, COUNT(*)
FROM Registration
GROUP BY StudentID, EventID
HAVING COUNT(*) > 1;


-- ==========================================
-- SECTION 5: CURSOR PROGRAMS
-- ==========================================

-- CURSOR 1: EVENT CAPACITY REPORT

DELIMITER $$

CREATE PROCEDURE sp_event_capacity_report(OUT p_events INT)
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_id, v_cap, v_used INT;
    DECLARE v_title VARCHAR(180);
    DECLARE v_msg TEXT;

    DECLARE cur_events CURSOR FOR
        SELECT EventID, Title, Capacity
        FROM Event
        ORDER BY EventID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_msg = MESSAGE_TEXT;

        SET p_events = -1;
        SELECT v_msg AS Error_Message;
    END;

    SET p_events = 0;

    DROP TEMPORARY TABLE IF EXISTS tmp_capacity;

    CREATE TEMPORARY TABLE tmp_capacity (
        EventID INT,
        Title VARCHAR(180),
        Capacity INT,
        Occupied INT,
        Seats_Left INT,
        Seat_Status VARCHAR(15)
    );

    OPEN cur_events;

    event_loop: LOOP

        FETCH cur_events
        INTO v_id, v_title, v_cap;

        IF v_done = 1 THEN
            LEAVE event_loop;
        END IF;

        SELECT COUNT(*) INTO v_used
        FROM Registration
        WHERE EventID = v_id
        AND RegistrationStatus IN ('Registered','Attended');

        INSERT INTO tmp_capacity
        VALUES (
            v_id,
            v_title,
            v_cap,
            v_used,
            GREATEST(v_cap - v_used, 0),
            IF(v_used >= v_cap, 'Full', 'Available')
        );

        SET p_events = p_events + 1;

    END LOOP;

    CLOSE cur_events;

    SELECT * FROM tmp_capacity ORDER BY EventID;

    DROP TEMPORARY TABLE tmp_capacity;

END$$

DELIMITER ;


-- CURSOR 2: SYNCHRONIZE ATTENDANCE

DELIMITER $$

CREATE PROCEDURE sp_sync_attendance(OUT p_fixed INT)
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_id INT;
    DECLARE v_msg TEXT;

    DECLARE cur_att CURSOR FOR
        SELECT r.RegistrationID
        FROM Registration r
        JOIN Attendance a
        ON a.RegistrationID = r.RegistrationID
        WHERE r.RegistrationStatus = 'Registered'
        AND a.AttendanceStatus IN ('Present','Late')
        ORDER BY r.RegistrationID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_msg = MESSAGE_TEXT;

        ROLLBACK;
        SET p_fixed = -1;
        SELECT v_msg AS Error_Message;
    END;

    START TRANSACTION;

    SET p_fixed = 0;

    OPEN cur_att;

    att_loop: LOOP

        FETCH cur_att INTO v_id;

        IF v_done = 1 THEN
            LEAVE att_loop;
        END IF;

        UPDATE Registration
        SET RegistrationStatus = 'Attended'
        WHERE RegistrationID = v_id
        AND RegistrationStatus = 'Registered';

        SET p_fixed = p_fixed + ROW_COUNT();

    END LOOP;

    CLOSE cur_att;

    COMMIT;

END$$

DELIMITER ;


-- ==========================================
-- SECTION 6: STORED PROCEDURES
-- ==========================================

-- PROCEDURE 1: REGISTER STUDENT

DELIMITER $$

CREATE PROCEDURE sp_register_student(
    IN p_student INT,
    IN p_event INT,
    OUT p_result VARCHAR(255)
)
BEGIN
    DECLARE v_capacity INT;
    DECLARE v_status VARCHAR(20);
    DECLARE v_used INT;
    DECLARE v_missing INT DEFAULT 0;
    DECLARE v_msg TEXT;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_missing = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_msg = MESSAGE_TEXT;

        ROLLBACK;

        SET p_result = CONCAT('Error: ', v_msg);
    END;

    START TRANSACTION;

    SELECT Capacity, Status
    INTO v_capacity, v_status
    FROM Event
    WHERE EventID = p_event
    FOR UPDATE;

    IF v_missing = 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Event not found';
    END IF;

    IF v_status <> 'Published' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Event is not open';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM Student
        WHERE StudentID = p_student
        AND Status = 'Active'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Student is not active or does not exist';
    END IF;

    IF EXISTS (
        SELECT 1 FROM Registration
        WHERE StudentID = p_student
        AND EventID = p_event
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Duplicate registration';
    END IF;

    SELECT COUNT(*) INTO v_used
    FROM Registration
    WHERE EventID = p_event
    AND RegistrationStatus IN ('Registered','Attended');

    IF v_used >= v_capacity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Event is full';
    END IF;

    INSERT INTO Registration
    (StudentID, EventID, RegistrationStatus, TicketType)
    VALUES
    (p_student, p_event, 'Registered', 'Student');

    COMMIT;

    SET p_result = 'Registration successful';

END$$

DELIMITER ;


-- PROCEDURE 2: STUDENT CHECK-IN

DELIMITER $$

CREATE PROCEDURE sp_check_in(
    IN p_registration INT,
    IN p_time DATETIME,
    OUT p_result VARCHAR(255)
)
BEGIN
    DECLARE v_status VARCHAR(20);
    DECLARE v_date DATE;
    DECLARE v_start TIME;
    DECLARE v_end TIME;
    DECLARE v_attendance VARCHAR(20);
    DECLARE v_missing INT DEFAULT 0;
    DECLARE v_msg TEXT;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_missing = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_msg = MESSAGE_TEXT;

        ROLLBACK;

        SET p_result = CONCAT('Error: ', v_msg);
    END;

    START TRANSACTION;

    SELECT r.RegistrationStatus,
           e.EventDate,
           e.StartTime,
           e.EndTime
    INTO v_status, v_date, v_start, v_end
    FROM Registration r
    JOIN Event e
    ON r.EventID = e.EventID
    WHERE r.RegistrationID = p_registration
    FOR UPDATE;

    IF v_missing = 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Registration not found';
    END IF;

    IF v_status <> 'Registered' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Registration not eligible';
    END IF;

    IF p_time IS NULL
       OR DATE(p_time) <> v_date
       OR TIME(p_time) > v_end THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid check-in time';
    END IF;

    IF EXISTS (
        SELECT 1 FROM Attendance
        WHERE RegistrationID = p_registration
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Attendance already recorded';
    END IF;

    IF TIME(p_time) > v_start THEN
        SET v_attendance = 'Late';
    ELSE
        SET v_attendance = 'Present';
    END IF;

    INSERT INTO Attendance
    (RegistrationID, CheckInTime, AttendanceStatus)
    VALUES
    (p_registration, p_time, v_attendance);

    UPDATE Registration
    SET RegistrationStatus = 'Attended'
    WHERE RegistrationID = p_registration;

    COMMIT;

    SET p_result =
        CONCAT('Check-in successful: ', v_attendance);

END$$

DELIMITER ;


-- ==========================================
-- SECTION 7: FUNCTIONS
-- ==========================================

-- FUNCTION 1: CALCULATE REMAINING SEATS

DELIMITER $$

CREATE FUNCTION fn_remaining_seats(p_event INT)
RETURNS INT
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_capacity INT;
    DECLARE v_used INT;
    DECLARE v_missing INT DEFAULT 0;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_missing = 1;

    SELECT Capacity INTO v_capacity
    FROM Event
    WHERE EventID = p_event;

    IF v_missing = 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Event not found';
    END IF;

    SELECT COUNT(*) INTO v_used
    FROM Registration
    WHERE EventID = p_event
    AND RegistrationStatus IN ('Registered','Attended');

    RETURN GREATEST(v_capacity - v_used, 0);

END$$

DELIMITER ;


-- FUNCTION 2: CALCULATE EVENT DURATION

DELIMITER $$

CREATE FUNCTION fn_event_duration(p_event INT)
RETURNS INT
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_start TIME;
    DECLARE v_end TIME;
    DECLARE v_missing INT DEFAULT 0;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_missing = 1;

    SELECT StartTime, EndTime
    INTO v_start, v_end
    FROM Event
    WHERE EventID = p_event;

    IF v_missing = 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Event not found';
    END IF;

    IF v_end <= v_start THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid time range';
    END IF;

    RETURN TIMESTAMPDIFF(
        MINUTE,
        TIMESTAMP('2000-01-01', v_start),
        TIMESTAMP('2000-01-01', v_end)
    );

END$$

DELIMITER ;


-- ==========================================
-- SECTION 8: TRIGGERS
-- ==========================================

-- TRIGGER 1: PREVENT OVERLAPPING VENUE SESSIONS

DELIMITER $$

CREATE TRIGGER trg_session_before_insert
BEFORE INSERT ON Event_Session
FOR EACH ROW
BEGIN

    IF NEW.EndTime <= NEW.StartTime THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid session time range';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM Venue
        WHERE VenueID = NEW.VenueID
        AND Status = 'Available'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Venue is unavailable';
    END IF;

    IF EXISTS (
        SELECT 1 FROM Event_Session s
        WHERE s.VenueID = NEW.VenueID
        AND s.SessionDate = NEW.SessionDate
        AND NEW.StartTime < s.EndTime
        AND NEW.EndTime > s.StartTime
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Venue already booked';
    END IF;

END$$

DELIMITER ;


-- TRIGGER 2: EVENT STATUS AUDIT

DELIMITER $$

CREATE TRIGGER trg_event_status_audit
AFTER UPDATE ON Event
FOR EACH ROW
BEGIN

    IF NOT (OLD.Status <=> NEW.Status) THEN

        INSERT INTO Event_Status_Audit
        (EventID, OldStatus, NewStatus, ChangedAt, ChangedBy)
        VALUES
        (NEW.EventID, OLD.Status, NEW.Status, NOW(), USER());

    END IF;

END$$

DELIMITER ;


-- ==========================================
-- SECTION 9: FINAL VERIFICATION
-- ==========================================

SHOW TABLES;

SHOW PROCEDURE STATUS
WHERE Db = DATABASE();

SHOW FUNCTION STATUS
WHERE Db = DATABASE();

SHOW TRIGGERS;


-- ==========================================
-- SECTION 10: VIVA DEMONSTRATION COMMANDS
-- REMOVE COMMENT SYMBOLS TO TEST INDIVIDUALLY
-- ==========================================


-- DEMO 1: CURSOR 1
-- CALL sp_event_capacity_report(@events);
-- SELECT @events AS Events_Processed;


-- DEMO 2: CURSOR 2
-- CALL sp_sync_attendance(@fixed);
-- SELECT @fixed AS Registrations_Fixed;
-- SELECT * FROM Registration;


-- DEMO 3: PROCEDURE 1 (SUCCESS)
-- CALL sp_register_student(2, 1, @result);
-- SELECT @result AS Message;


-- DEMO 3: PROCEDURE 1 (EVENT FULL)
-- CALL sp_register_student(3, 2, @result);
-- SELECT @result AS Message;


-- DEMO 3: PROCEDURE 1 (DUPLICATE)
-- CALL sp_register_student(2, 1, @result);
-- SELECT @result AS Message;


-- DEMO 4: PROCEDURE 2
-- CALL sp_check_in(3, '2026-12-05 10:05:00', @result);
-- SELECT @result AS Message;
-- SELECT * FROM Attendance;


-- DEMO 5: FUNCTION 1
-- SELECT EventID, Title,
-- fn_remaining_seats(EventID) AS Seats_Left
-- FROM Event;


-- DEMO 6: FUNCTION 2
-- SELECT EventID, Title,
-- fn_event_duration(EventID) AS Duration_Minutes
-- FROM Event;


-- DEMO 7: TRIGGER 1 (VALID SESSION)
-- INSERT INTO Event_Session
-- (EventID, SessionNo, SessionTitle, SessionDate,
-- StartTime, EndTime, VenueID)
-- VALUES
-- (1, 2, 'Project Showcase', '2026-12-05',
-- '13:00:00', '14:00:00', 1);


-- DEMO 7: TRIGGER 1 (INVALID SESSION)
-- INSERT INTO Event_Session
-- (EventID, SessionNo, SessionTitle, SessionDate,
-- StartTime, EndTime, VenueID)
-- VALUES
-- (1, 3, 'Conflicting Session', '2026-12-05',
-- '10:30:00', '11:30:00', 1);


-- DEMO 8: TRIGGER 2
-- UPDATE Event SET Status = 'Ongoing' WHERE EventID = 1;
-- UPDATE Event SET Status = 'Completed' WHERE EventID = 1;
-- SELECT * FROM Event_Status_Audit;


-- END OF DBMS PROJECT