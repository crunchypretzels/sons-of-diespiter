/datum/job/roguetown/bathmaster
	title = "Bathmaster"
	flag = BATHMASTER
	department_flag = BURGHERS
	faction = "Station"
	total_positions = 1
	spawn_positions = 1
	f_title = "Bathmatron"
	forbidden_races = list(RACES_DESPISED)
	tutorial = "You are renting out the bathhouse in a joint operation with the Innkeep. You provide security for the bathwenches and help them to find work--when you're not being a trouble-making rake that others suffer to tolerate."
	allowed_sexes = list(MALE, FEMALE)
	outfit = /datum/outfit/job/roguetown/bathmaster
	display_order = JDO_BATHMASTER
	give_bank_account = 20
	min_pq = 1
	max_pq = null
	round_contrib_points = 3
	cmode_music = 'sound/music/cmode/nobility/combat_spymaster.ogg'

	job_traits = list(
		TRAIT_SEEPRICES,
		TRAIT_CICERONE,
		TRAIT_NUTCRACKER,
		TRAIT_GOODLOVER,
		TRAIT_HOMESTEAD_EXPERT,
		TRAIT_GOOD_MASSEUR,
		TRAIT_BATHHOUSE
	)

	advclass_cat_rolls = list(CTAG_BATHMOM = 2)
	job_subclasses = list(
		/datum/advclass/bathmaster
	)
	has_subprefs = TRUE


/datum/advclass/bathmaster
	name = "Bathmaster"
	tutorial = "You are renting out the bathhouse in a joint operation with the Innkeep. You provide security for the bathwenches and help them to find work--when you're not being a trouble-making rake that others suffer to tolerate."
	outfit = /datum/outfit/job/roguetown/bathmaster/basic
	category_tags = list(CTAG_BATHMOM)
	subclass_spells = list(
		/obj/effect/proc_holder/spell/invoked/massage,
		/obj/effect/proc_holder/spell/invoked/takeapprentice,
	)
	subclass_languages = list(/datum/language/thievescant)
	subclass_stats = list(
		STATKEY_WIL = 1,
		STATKEY_STR = 1,
		STATKEY_CON = 1,
		STATKEY_INT = 1
	)
	subclass_stashed_items = list(
		"Wax Putty I" = /obj/item/waxputty,
		"Wax Putty II" = /obj/item/waxputty,
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/lockpicking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_NOVICE,
	)
	tempo_capable = FALSE

/datum/outfit/job/roguetown/bathmaster/basic/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)
	head = /obj/item/lockpick/goldpin/silver
	shoes = /obj/item/clothing/shoes/roguetown/boots
	belt = /obj/item/storage/belt/rogue/leather/black
	shirt = /obj/item/clothing/suit/roguetown/shirt/tunic/purple
	wrists = /obj/item/storage/keyring/bathmaster
	neck = /obj/item/storage/belt/rogue/pouch/merchant/coins
	pants = /obj/item/clothing/under/roguetown/trou/leather
	beltl = /obj/item/rogueweapon/whip

	backl = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/reagent_containers/food/snacks/grown/rogue/swampweeddry = 2,
		/obj/item/reagent_containers/powder/moondust = 2,
		/obj/item/reagent_containers/powder/spice = 1,
		/obj/item/mini_flagpole/bathhouse,
		)

	if(should_wear_masc_clothes(H))
		armor = /obj/item/clothing/suit/roguetown/armor/leather/vest/sailor/nightman
		H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/zeth]
	else if(should_wear_femme_clothes(H))
		armor = /obj/item/clothing/suit/roguetown/armor/armordress/alt

/datum/job/roguetown/bathmaster/Topic(href, list/href_list) // see bathmaiden/merc
	var/client/C = usr.client
	if(!C || !C.prefs)
		return
	var/list/roleprefs = get_roleprefs(C)
	if(href_list["master_ad"])
		roleprefs["master_ad"] = tgui_input_text(usr, "How do you advertise yourself?", "Rosewall", max_length=300)
		update_subprefs_window(usr)
	. = ..()

/datum/job/roguetown/bathmaster/update_subprefs_window(mob/user)
	var/client/C = usr.client
	if(!C || !C.prefs)
		return
	var/list/roleprefs = get_roleprefs(C)
	var/HTML = {"
		<i>Set your advertisement here to automatically enroll with the Rosewall on spawn. You'll be set to 'Available' status immediately if this is set.</i><br/>
		<b>Rosewall advertisement:</b> <a href="?src=[REF(src)];master_ad=1">Edit</a>
		[roleprefs["master_ad"] ? "<hr/>[html_encode(roleprefs["master_ad"])]<hr/>":""]
		<center><a href="?src=[REF(src)];subprefsexit=1">EXIT</a>\t\t<a href="?src=[REF(src)];subprefsreset=1">RESET</a></center>
	"}
	var/datum/browser/popup = new(user, "[JOB_SUBPREFS_WINDOW_ID]", "<div align='center'>[title] Preferences</div>", 500, 350)
	popup.set_content(HTML)
	popup.open(FALSE)
	if(winexists(usr, "[JOB_SUBPREFS_WINDOW_ID]"))
		winset(usr, "[JOB_SUBPREFS_WINDOW_ID]", "focus=true")

/datum/advclass/bathmaster/post_equip(mob/living/carbon/human/H)
	. = ..()
	var/datum/job/roguetown/bathmaster/bathmaster_job = SSjob.GetJob(H.job)
	var/list/roleprefs = bathmaster_job?.get_roleprefs(H.client)
	if(!roleprefs["master_ad"])
		return
	for(var/obj/structure/roguemachine/rosewall/board in SSroguemachine.rosewalls)
		board.set_worker_advert(H, roleprefs["master_ad"])
		break
