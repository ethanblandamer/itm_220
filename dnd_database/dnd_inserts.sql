INSERT INTO difficulty_modifier_type
    (difficulty_modifier_type_id, difficulty_modifier_type_name)
VALUES
    (1, 'Time');

INSERT INTO difficulty_modifier_type
    (difficulty_modifier_type_id, difficulty_modifier_type_name)
VALUES
    (2, 'Distance');

INSERT INTO difficulty_modifier_type
    (difficulty_modifier_type_id, difficulty_modifier_type_name)
VALUES
    (3, 'Weight');



INSERT INTO class (class_id, class_name)
VALUES (1, 'Fighter');

INSERT INTO class (class_id, class_name)
VALUES (2, 'Wizard');

INSERT INTO class (class_id, class_name)
VALUES (3, 'Rogue');

INSERT INTO class (class_id, class_name)
VALUES (4, 'Ranger');

INSERT INTO class (class_id, class_name)
VALUES (5, 'Barbarian');

INSERT INTO class (class_id, class_name)
VALUES (6, 'Bard');



INSERT INTO `user` (user_name)
VALUES ('Ethan');

INSERT INTO `user` (user_name)
VALUES ('Sarah');

INSERT INTO `user` (user_name)
VALUES ('Marcus');

INSERT INTO `user` (user_name)
VALUES ('Olivia');

INSERT INTO `user` (user_name)
VALUES ('Daniel');



INSERT INTO exercise
    (exercise_name, difficulty_modifier_type_id)
VALUES
    ('Plank', 1);

INSERT INTO exercise
    (exercise_name, difficulty_modifier_type_id)
VALUES
    ('Running', 2);

INSERT INTO exercise
    (exercise_name, difficulty_modifier_type_id)
VALUES
    ('Goblet Squat', 3);

INSERT INTO exercise
    (exercise_name, difficulty_modifier_type_id)
VALUES
    ('Wall Sit', 1);

INSERT INTO exercise
    (exercise_name, difficulty_modifier_type_id)
VALUES
    ('Walking', 2);



INSERT INTO dice (dice_name)
VALUES
    ('d4'),
    ('d6'),
    ('d8'),
    ('d10'),
    ('d20');



INSERT INTO current_level (current_level_id)
VALUES
    (1),
    (2),
    (3),
    (4),
    (5);



INSERT INTO class_has_exercise (class_id, exercise_id, unlock_level)
VALUES
    (1, 1, '1'),
    (2, 2, '1'),
    (3, 3, '2'),
    (4, 4, '1'),
    (5, 5, '2');  



INSERT INTO class_has_exercise_has_current_level (class_id, exercise_id, current_level_id, max_reps)
VALUES
    (1, 1, 1, '30 seconds'),
    (2, 2, 1, '1 mile'),
    (3, 3, 2, '10 reps'),
    (4, 4, 1, '45 seconds'),
    (5, 5, 2, '2 miles');



INSERT INTO `character`
    (character_name, user_id, current_level_id, class_id)
VALUES
    ('Thorin', 1, 2, 1),
    ('Elara', 2, 3, 2),
    ('Kael', 3, 1, 3),
    ('Lyra', 4, 2, 4),
    ('Borin', 5, 4, 5);