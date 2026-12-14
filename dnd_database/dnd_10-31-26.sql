-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema puppies
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema puppies
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `puppies` DEFAULT CHARACTER SET utf8mb3 ;
-- -----------------------------------------------------
-- Schema dnd_workout_system
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema dnd_workout_system
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `dnd_workout_system` DEFAULT CHARACTER SET utf8mb3 ;
USE `puppies` ;

-- -----------------------------------------------------
-- Table `puppies`.`breed`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `puppies`.`breed` (
  `breed_id` INT NOT NULL AUTO_INCREMENT,
  `breed_name` VARCHAR(40) NOT NULL,
  PRIMARY KEY (`breed_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 12
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `puppies`.`kennel`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `puppies`.`kennel` (
  `kennel_id` INT NOT NULL AUTO_INCREMENT,
  `kennel_name` VARCHAR(50) NOT NULL,
  `location` VARCHAR(55) NOT NULL,
  PRIMARY KEY (`kennel_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 7
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `puppies`.`puppy`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `puppies`.`puppy` (
  `puppy_id` INT NOT NULL AUTO_INCREMENT,
  `puppy_name` VARCHAR(45) NOT NULL,
  `kennel_id` INT NOT NULL,
  `breed_id` INT NOT NULL,
  `date_of_birth` DATE NULL DEFAULT NULL,
  PRIMARY KEY (`puppy_id`),
  INDEX `fk_puppy_kennel1_idx` (`kennel_id` ASC) VISIBLE,
  INDEX `fk_puppy_breed1_idx` (`breed_id` ASC) VISIBLE,
  CONSTRAINT `fk_puppy_breed1`
    FOREIGN KEY (`breed_id`)
    REFERENCES `puppies`.`breed` (`breed_id`),
  CONSTRAINT `fk_puppy_kennel1`
    FOREIGN KEY (`kennel_id`)
    REFERENCES `puppies`.`kennel` (`kennel_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 31
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `puppies`.`trick`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `puppies`.`trick` (
  `trick_id` INT NOT NULL AUTO_INCREMENT,
  `trick_name` VARCHAR(40) NOT NULL,
  PRIMARY KEY (`trick_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 11
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `puppies`.`puppy_trick`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `puppies`.`puppy_trick` (
  `puppy_trick_id` INT NOT NULL AUTO_INCREMENT,
  `trick_where_learned` INT NOT NULL,
  `trick_id` INT NOT NULL,
  `puppy_id` INT NOT NULL,
  `puppy_trick_ability` INT NOT NULL,
  PRIMARY KEY (`puppy_trick_id`),
  UNIQUE INDEX `uq_puppy_trick_pair` (`puppy_id` ASC, `trick_id` ASC) VISIBLE,
  INDEX `fk_puppy_has_trick_kennel1_idx` (`trick_where_learned` ASC) VISIBLE,
  INDEX `fk_puppy_trick_trick1_idx` (`trick_id` ASC) VISIBLE,
  INDEX `fk_puppy_trick_puppy1_idx` (`puppy_id` ASC) VISIBLE,
  CONSTRAINT `fk_puppy_has_trick_kennel1`
    FOREIGN KEY (`trick_where_learned`)
    REFERENCES `puppies`.`kennel` (`kennel_id`),
  CONSTRAINT `fk_puppy_trick_puppy1`
    FOREIGN KEY (`puppy_id`)
    REFERENCES `puppies`.`puppy` (`puppy_id`),
  CONSTRAINT `fk_puppy_trick_trick1`
    FOREIGN KEY (`trick_id`)
    REFERENCES `puppies`.`trick` (`trick_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 42
DEFAULT CHARACTER SET = utf8mb3;

USE `dnd_workout_system` ;

-- -----------------------------------------------------
-- Table `dnd_workout_system`.`class`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dnd_workout_system`.`class` (
  `class_id` INT NOT NULL AUTO_INCREMENT,
  `class_name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`class_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 10
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `dnd_workout_system`.`current_level`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dnd_workout_system`.`current_level` (
  `current_level_id` INT NOT NULL,
  PRIMARY KEY (`current_level_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `dnd_workout_system`.`user`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dnd_workout_system`.`user` (
  `user_id` INT NOT NULL AUTO_INCREMENT,
  `user_name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`user_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 12
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `dnd_workout_system`.`character`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dnd_workout_system`.`character` (
  `character_id` INT NOT NULL AUTO_INCREMENT,
  `character_name` VARCHAR(45) NOT NULL,
  `user_id` INT NOT NULL,
  `class_id` INT NOT NULL,
  `current_level_id` INT NOT NULL,
  PRIMARY KEY (`character_id`),
  INDEX `fk_character_user1_idx` (`user_id` ASC) VISIBLE,
  INDEX `fk_character_class1_idx` (`class_id` ASC) VISIBLE,
  INDEX `fk_character_current_level1_idx` (`current_level_id` ASC) VISIBLE,
  CONSTRAINT `fk_character_class1`
    FOREIGN KEY (`class_id`)
    REFERENCES `dnd_workout_system`.`class` (`class_id`),
  CONSTRAINT `fk_character_current_level1`
    FOREIGN KEY (`current_level_id`)
    REFERENCES `dnd_workout_system`.`current_level` (`current_level_id`),
  CONSTRAINT `fk_character_user1`
    FOREIGN KEY (`user_id`)
    REFERENCES `dnd_workout_system`.`user` (`user_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 41
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `dnd_workout_system`.`difficulty_modifier_type`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dnd_workout_system`.`difficulty_modifier_type` (
  `difficulty_modifier_type_id` INT NOT NULL AUTO_INCREMENT,
  `difficulty_modifier_type_name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`difficulty_modifier_type_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 4
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `dnd_workout_system`.`exercise`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dnd_workout_system`.`exercise` (
  `exercise_id` INT NOT NULL AUTO_INCREMENT,
  `exercise_name` VARCHAR(45) NOT NULL,
  `difficulty_modifier_type_id` INT NOT NULL,
  PRIMARY KEY (`exercise_id`),
  INDEX `fk_exercise_difficulty_modifier_type1_idx` (`difficulty_modifier_type_id` ASC) VISIBLE,
  CONSTRAINT `fk_exercise_difficulty_modifier_type1`
    FOREIGN KEY (`difficulty_modifier_type_id`)
    REFERENCES `dnd_workout_system`.`difficulty_modifier_type` (`difficulty_modifier_type_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 21
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `dnd_workout_system`.`class_has_exercise`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dnd_workout_system`.`class_has_exercise` (
  `class_id` INT NOT NULL,
  `exercise_id` INT NOT NULL,
  `unlock_level` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`class_id`, `exercise_id`),
  INDEX `fk_class_has_exercise_exercise1_idx` (`exercise_id` ASC) VISIBLE,
  INDEX `fk_class_has_exercise_class_idx` (`class_id` ASC) VISIBLE,
  CONSTRAINT `fk_class_has_exercise_class`
    FOREIGN KEY (`class_id`)
    REFERENCES `dnd_workout_system`.`class` (`class_id`),
  CONSTRAINT `fk_class_has_exercise_exercise1`
    FOREIGN KEY (`exercise_id`)
    REFERENCES `dnd_workout_system`.`exercise` (`exercise_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `dnd_workout_system`.`class_has_exercise_has_current_level`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dnd_workout_system`.`class_has_exercise_has_current_level` (
  `class_id` INT NOT NULL,
  `exercise_id` INT NOT NULL,
  `current_level_id` INT NOT NULL,
  `max_reps` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`class_id`, `exercise_id`, `current_level_id`),
  INDEX `fk_class_has_exercise_has_current_level_current_level1_idx` (`current_level_id` ASC) VISIBLE,
  INDEX `fk_class_has_exercise_has_current_level_class_has_exercise1_idx` (`class_id` ASC, `exercise_id` ASC) VISIBLE,
  CONSTRAINT `fk_class_has_exercise_has_current_level_class_has_exercise1`
    FOREIGN KEY (`class_id` , `exercise_id`)
    REFERENCES `dnd_workout_system`.`class_has_exercise` (`class_id` , `exercise_id`),
  CONSTRAINT `fk_class_has_exercise_has_current_level_current_level1`
    FOREIGN KEY (`current_level_id`)
    REFERENCES `dnd_workout_system`.`current_level` (`current_level_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `dnd_workout_system`.`dice`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dnd_workout_system`.`dice` (
  `dice_id` INT NOT NULL AUTO_INCREMENT,
  `dice_name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`dice_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 6
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `dnd_workout_system`.`workout`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dnd_workout_system`.`workout` (
  `workout_id` INT NOT NULL AUTO_INCREMENT,
  `character_id` INT NOT NULL,
  `workout_date` DATETIME NOT NULL,
  `notes` VARCHAR(255) NULL DEFAULT NULL,
  PRIMARY KEY (`workout_id`),
  INDEX `character_id` (`character_id` ASC) VISIBLE,
  CONSTRAINT `workout_ibfk_1`
    FOREIGN KEY (`character_id`)
    REFERENCES `dnd_workout_system`.`character` (`character_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `dnd_workout_system`.`workout_exercise`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dnd_workout_system`.`workout_exercise` (
  `workout_exercise_id` INT NOT NULL AUTO_INCREMENT,
  `workout_id` INT NOT NULL,
  `exercise_id` INT NOT NULL,
  `quantity` DECIMAL(10,2) NOT NULL,
  `measurement_unit` VARCHAR(20) NOT NULL,
  `sets` INT NULL DEFAULT NULL,
  PRIMARY KEY (`workout_exercise_id`),
  INDEX `workout_id` (`workout_id` ASC) VISIBLE,
  INDEX `exercise_id` (`exercise_id` ASC) VISIBLE,
  CONSTRAINT `workout_exercise_ibfk_1`
    FOREIGN KEY (`workout_id`)
    REFERENCES `dnd_workout_system`.`workout` (`workout_id`),
  CONSTRAINT `workout_exercise_ibfk_2`
    FOREIGN KEY (`exercise_id`)
    REFERENCES `dnd_workout_system`.`exercise` (`exercise_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
