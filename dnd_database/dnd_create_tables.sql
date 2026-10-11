CREATE DATABASE dnd_workout_system;
USE dnd_workout_system;


CREATE TABLE `class` (
    class_id INT AUTO_INCREMENT PRIMARY KEY,
    class_name VARCHAR(45) NOT NULL
);


CREATE TABLE difficulty_modifier_type (
    difficulty_modifier_type_id INT AUTO_INCREMENT PRIMARY KEY,
    difficulty_modifier_type_name VARCHAR(45) NOT NULL
);


CREATE TABLE exercise (
    exercise_id INT AUTO_INCREMENT PRIMARY KEY,
    exercise_name VARCHAR(45) NOT NULL,
    difficulty_modifier_type_id INT NOT NULL,

    FOREIGN KEY (difficulty_modifier_type_id)
        REFERENCES difficulty_modifier_type(difficulty_modifier_type_id)
);


CREATE TABLE dice (
    dice_id INT AUTO_INCREMENT PRIMARY KEY,
    dice_name VARCHAR(45) NOT NULL
);


CREATE TABLE class_has_exercise (
    class_id INT NOT NULL,
    exercise_id INT NOT NULL,
    unlock_level VARCHAR(45) NOT NULL,

    PRIMARY KEY (class_id, exercise_id),

    FOREIGN KEY (class_id)
        REFERENCES `class`(class_id),

    FOREIGN KEY (exercise_id)
        REFERENCES exercise(exercise_id)
);


CREATE TABLE current_level (
    current_level_id INT PRIMARY KEY
);


CREATE TABLE class_has_exercise_has_current_level (
    class_id INT NOT NULL,
    exercise_id INT NOT NULL,
    current_level_id INT NOT NULL,
    max_reps VARCHAR(45) NOT NULL,

    PRIMARY KEY (class_id, exercise_id, current_level_id),

    FOREIGN KEY (class_id, exercise_id)
        REFERENCES class_has_exercise(class_id, exercise_id),

    FOREIGN KEY (current_level_id)
        REFERENCES current_level(current_level_id)
);


CREATE TABLE `user` (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(45) NOT NULL
);


CREATE TABLE `character` (
    character_id INT AUTO_INCREMENT PRIMARY KEY,
    character_name VARCHAR(45) NOT NULL,
    user_id INT NOT NULL,
    current_level_id INT NOT NULL,
    class_id INT NOT NULL,

    FOREIGN KEY (user_id)
        REFERENCES `user`(user_id),

    FOREIGN KEY (current_level_id)
        REFERENCES current_level(current_level_id),

    FOREIGN KEY (class_id)
        REFERENCES `class`(class_id)
);