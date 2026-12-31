class_name SaveHelper

static var characters_folder: String = 'characters'

static func load_characters() -> Array[StoredPlayerStatus]:
	var dir = _open_characters_dir()
	var characters: Array[StoredPlayerStatus]
	
	for file in dir.get_files():
		var character = load_character('user://' + characters_folder + '/' + file)
		characters.push_front(character)
	
	return characters

static func load_character(path: String) -> StoredPlayerStatus:
	var file = FileAccess.open(path, FileAccess.READ)
	#return bytes_to_var(file.get_buffer(file.get_length())) as StoredPlayerStatus
	var terst = file.get_var(true)
	return terst as StoredPlayerStatus

static func save_new_character(character: StoredPlayerStatus) -> void:
	var new_character_id = _new_character_id()
	save_character('user://' + characters_folder + '/' + str(new_character_id) + '.dat', character)

static func save_character(path: String, character: StoredPlayerStatus) -> void:
	var file = FileAccess.open(path, FileAccess.WRITE)
	
	if (file == null):
		# TODO Error
		pass
	
	if (!file.store_var(character, true)):
		# TODO Error
		pass
	
	file.close()

static func _open_characters_dir() -> DirAccess:
	var dir = DirAccess.open('user://')
	if (!dir.dir_exists(characters_folder)):
		dir.make_dir(characters_folder)
	
	return DirAccess.open('user://' + characters_folder)

static func _new_character_id() -> int:
	var dir = _open_characters_dir()
	
	var current_id = 1
	
	for file in dir.get_files():
		var file_name_parts = file.split('.')
		var file_name = file_name_parts[0]
		
		if (!file_name.is_valid_int()):
			continue
		
		var character_id = file_name.to_int()
		if (character_id == current_id):
			current_id += 1
	
	return current_id
