SELECT class_id, class_name FROM `class` ORDER BY class_id;

SELECT difficulty_modifier_type_id, difficulty_modifier_type_name
FROM difficulty_modifier_type
ORDER BY difficulty_modifier_type_id
;

SELECT exercise_id, exercise_name, difficulty_modifier_type_id
FROM exercise
ORDER BY exercise_id
;

SELECT dice_id, dice_name FROM dice ORDER BY dice_id;

SELECT class_id, exercise_id, unlock_level
FROM class_has_exercise
ORDER BY class_id, exercise_id
;

SELECT current_level_id FROM current_level ORDER BY current_level_id;

SELECT class_id, exercise_id, current_level_id, max_reps
FROM class_has_exercise_has_current_level
ORDER BY class_id, exercise_id, current_level_id
;

SELECT user_id, user_name FROM `user` ORDER BY user_id;

SELECT character_id, character_name, user_id, current_level_id, class_id
FROM `character`
ORDER BY character_id
;


select user_id, user_name from dnd_workout_system.user where user_name like "e%";

select character_name, user_id from dnd_workout_system.character where class_id = 7 order by user_id;