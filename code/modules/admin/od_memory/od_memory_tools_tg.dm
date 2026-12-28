#ifdef OPENDREAM
/datum/od_memory_tools/allowed(client/user)
	return check_rights_for(user, R_DEBUG)

/datum/od_memory_tools/log_path()
	return "[GLOB.log_directory]/memory.log"

/datum/od_memory_tools/note(client/user, text)
	log_admin("[key_name(user)] [text].")
	message_admins("[key_name_admin(user)] [text].")

/datum/od_memory_tools/show_window(client/user, id, title, html, width, height)
	var/datum/browser/browser = new(user, id, title, width, height)
	browser.set_head_content("<title>[title]</title>")
	browser.set_content(html)
	browser.open()

/datum/od_memory_tools/tell(client/user, text)
	to_chat(user, span_adminnotice(text), confidential = TRUE)

ADMIN_VERB(od_memory_stats, R_DEBUG, "Memory Stats", "Shows the server's memory use and what's taking it up.", ADMIN_CATEGORY_DEBUG)
	od_memory_tools.show_stats(user)
	BLACKBOX_LOG_ADMIN_VERB("Memory Stats")

ADMIN_VERB(od_memory_types, R_DEBUG, "Memory By Type", "Shows how many instances of each type exist.", ADMIN_CATEGORY_DEBUG)
	od_memory_tools.show_types(user)
	BLACKBOX_LOG_ADMIN_VERB("Memory By Type")

ADMIN_VERB(od_memory_mark, R_DEBUG, "Mark Memory", "Saves the current instance counts to compare against in Memory Growth.", ADMIN_CATEGORY_DEBUG)
	od_memory_tools.mark(user)
	BLACKBOX_LOG_ADMIN_VERB("Mark Memory")

ADMIN_VERB(od_memory_growth, R_DEBUG, "Memory Growth", "Shows which types have grown since a memory mark.", ADMIN_CATEGORY_DEBUG)
	od_memory_tools.show_growth(user)
	BLACKBOX_LOG_ADMIN_VERB("Memory Growth")

ADMIN_VERB(od_proc_times, R_DEBUG, "Proc Times", "Times every proc to see which ones take the most CPU.", ADMIN_CATEGORY_DEBUG)
	od_memory_tools.show_proc_times(user)
	BLACKBOX_LOG_ADMIN_VERB("Proc Times")

ADMIN_VERB(od_client_traffic, R_DEBUG, "Client Traffic", "Shows what the server has sent to each client and what's still queued.", ADMIN_CATEGORY_DEBUG)
	od_memory_tools.show_clients(user)
	BLACKBOX_LOG_ADMIN_VERB("Client Traffic")
#endif
