# ana menu script

extends Control

# continue button referansı
@onready var btn_continue = $CenterContainer2/VBoxContainer/btn_continue
@onready var btn_load = $CenterContainer2/VBoxContainer/btn_loadgame

func _ready():
	# kayıt klasörü yolu
	var save_path = "C:/Users/%s/GraveHarvest/saves" % OS.get_environment("USERNAME")
	
	# klasör var mı kontrol et
	if not DirAccess.dir_exists_absolute(save_path):
		# klasör yoksa butonu kapat
		btn_continue.disabled = true
		btn_continue.disabled = true
		return
	
	# klasörü aç
	var dir = DirAccess.open(save_path)
	
	# dosya var mı kontrol
	var has_save = false
	
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		
		while file_name != "":
			# gizli dosya ve klasörleri atla
			if not dir.current_is_dir():
				has_save = true
				break
			file_name = dir.get_next()
		
		dir.list_dir_end()
	
	# save yoksa butonu kapat
	btn_continue.disabled = not has_save
