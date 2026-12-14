-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema retro_replay_normalized
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema retro_replay_normalized
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `retro_replay_normalized` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `retro_replay_normalized` ;

-- -----------------------------------------------------
-- Table `retro_replay_normalized`.`cashier`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `retro_replay_normalized`.`cashier` (
  `cashier_id` INT NOT NULL AUTO_INCREMENT,
  `cashier_name` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`cashier_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 3
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `retro_replay_normalized`.`console`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `retro_replay_normalized`.`console` (
  `console_id` INT NOT NULL AUTO_INCREMENT,
  `console_name` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`console_id`),
  UNIQUE INDEX `console_name` (`console_name` ASC) VISIBLE)
ENGINE = InnoDB
AUTO_INCREMENT = 6
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `retro_replay_normalized`.`customer`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `retro_replay_normalized`.`customer` (
  `customer_id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(100) NOT NULL,
  `last_name` VARCHAR(100) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `phone_number` VARCHAR(30) NULL DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE INDEX `email` (`email` ASC) VISIBLE)
ENGINE = InnoDB
AUTO_INCREMENT = 6
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `retro_replay_normalized`.`genre`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `retro_replay_normalized`.`genre` (
  `genre_id` INT NOT NULL AUTO_INCREMENT,
  `genre_name` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`genre_id`),
  UNIQUE INDEX `genre_name` (`genre_name` ASC) VISIBLE)
ENGINE = InnoDB
AUTO_INCREMENT = 7
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `retro_replay_normalized`.`game`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `retro_replay_normalized`.`game` (
  `game_id` INT NOT NULL AUTO_INCREMENT,
  `game_name` VARCHAR(100) NOT NULL,
  `genre_id` INT NOT NULL,
  `release_year` INT NULL DEFAULT NULL,
  PRIMARY KEY (`game_id`),
  INDEX `genre_id` (`genre_id` ASC) VISIBLE,
  CONSTRAINT `game_ibfk_1`
    FOREIGN KEY (`genre_id`)
    REFERENCES `retro_replay_normalized`.`genre` (`genre_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 7
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `retro_replay_normalized`.`game_condition`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `retro_replay_normalized`.`game_condition` (
  `condition_id` INT NOT NULL AUTO_INCREMENT,
  `condition_name` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`condition_id`),
  UNIQUE INDEX `condition_name` (`condition_name` ASC) VISIBLE)
ENGINE = InnoDB
AUTO_INCREMENT = 4
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `retro_replay_normalized`.`game_edition`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `retro_replay_normalized`.`game_edition` (
  `edition_id` INT NOT NULL AUTO_INCREMENT,
  `game_id` INT NOT NULL,
  `console_id` INT NOT NULL,
  `condition_id` INT NOT NULL,
  PRIMARY KEY (`edition_id`),
  UNIQUE INDEX `game_id` (`game_id` ASC, `console_id` ASC, `condition_id` ASC) VISIBLE,
  INDEX `console_id` (`console_id` ASC) VISIBLE,
  INDEX `condition_id` (`condition_id` ASC) VISIBLE,
  CONSTRAINT `game_edition_ibfk_1`
    FOREIGN KEY (`game_id`)
    REFERENCES `retro_replay_normalized`.`game` (`game_id`),
  CONSTRAINT `game_edition_ibfk_2`
    FOREIGN KEY (`console_id`)
    REFERENCES `retro_replay_normalized`.`console` (`console_id`),
  CONSTRAINT `game_edition_ibfk_3`
    FOREIGN KEY (`condition_id`)
    REFERENCES `retro_replay_normalized`.`game_condition` (`condition_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 13
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `retro_replay_normalized`.`inventory`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `retro_replay_normalized`.`inventory` (
  `inventory_id` INT NOT NULL AUTO_INCREMENT,
  `edition_id` INT NOT NULL,
  `quantity_on_hand` INT NOT NULL DEFAULT '0',
  `shelf_location` VARCHAR(20) NULL DEFAULT NULL,
  `reorder_level` INT NOT NULL,
  PRIMARY KEY (`inventory_id`),
  UNIQUE INDEX `edition_id` (`edition_id` ASC) VISIBLE,
  CONSTRAINT `inventory_ibfk_1`
    FOREIGN KEY (`edition_id`)
    REFERENCES `retro_replay_normalized`.`game_edition` (`edition_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 13
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `retro_replay_normalized`.`pricing`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `retro_replay_normalized`.`pricing` (
  `edition_id` INT NOT NULL,
  `list_price` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`edition_id`),
  CONSTRAINT `pricing_ibfk_1`
    FOREIGN KEY (`edition_id`)
    REFERENCES `retro_replay_normalized`.`game_edition` (`edition_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `retro_replay_normalized`.`store`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `retro_replay_normalized`.`store` (
  `store_id` INT NOT NULL AUTO_INCREMENT,
  `store_location` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`store_id`),
  UNIQUE INDEX `store_location` (`store_location` ASC) VISIBLE)
ENGINE = InnoDB
AUTO_INCREMENT = 3
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `retro_replay_normalized`.`sale`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `retro_replay_normalized`.`sale` (
  `sale_id` VARCHAR(10) NOT NULL,
  `sale_date` DATE NOT NULL,
  `customer_id` INT NOT NULL,
  `edition_id` INT NOT NULL,
  `unit_price` DECIMAL(10,2) NOT NULL,
  `discount` DECIMAL(10,2) NULL DEFAULT NULL,
  `cashier_id` INT NOT NULL,
  `store_id` INT NOT NULL,
  PRIMARY KEY (`sale_id`),
  INDEX `customer_id` (`customer_id` ASC) VISIBLE,
  INDEX `edition_id` (`edition_id` ASC) VISIBLE,
  INDEX `cashier_id` (`cashier_id` ASC) VISIBLE,
  INDEX `store_id` (`store_id` ASC) VISIBLE,
  CONSTRAINT `sale_ibfk_1`
    FOREIGN KEY (`customer_id`)
    REFERENCES `retro_replay_normalized`.`customer` (`customer_id`),
  CONSTRAINT `sale_ibfk_2`
    FOREIGN KEY (`edition_id`)
    REFERENCES `retro_replay_normalized`.`game_edition` (`edition_id`),
  CONSTRAINT `sale_ibfk_3`
    FOREIGN KEY (`cashier_id`)
    REFERENCES `retro_replay_normalized`.`cashier` (`cashier_id`),
  CONSTRAINT `sale_ibfk_4`
    FOREIGN KEY (`store_id`)
    REFERENCES `retro_replay_normalized`.`store` (`store_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
