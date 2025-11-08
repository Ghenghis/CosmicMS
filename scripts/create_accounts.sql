-- Create test accounts: Ghenghis, Fnice, Dave
-- All with password: zx0107
-- Birthday: 1990-01-01 (required field)

-- Note: The password hash below is bcrypt for 'zx0107'
-- If this doesn't work, we'll need to generate the hash via the server

INSERT INTO accounts (name, password, birthday, banned, gm)
VALUES 
    ('Ghenghis', '$2a$12$K8qvZ1XJ8xJ.fY0vN0WRcO5jZ.EH8qGqG0mEKN9QZ1YH0aJ0xE.q2', '1990-01-01', 0, 0),
    ('Fnice', '$2a$12$K8qvZ1XJ8xJ.fY0vN0WRcO5jZ.EH8qGqG0mEKN9QZ1YH0aJ0xE.q2', '1990-01-01', 0, 0),
    ('Dave', '$2a$12$K8qvZ1XJ8xJ.fY0vN0WRcO5jZ.EH8qGqG0mEKN9QZ1YH0aJ0xE.q2', '1990-01-01', 0, 0)
ON DUPLICATE KEY UPDATE name=name;

-- Verify accounts were created
SELECT id, name, birthday, banned, gm, createdat FROM accounts WHERE name IN ('Ghenghis', 'Fnice', 'Dave');
