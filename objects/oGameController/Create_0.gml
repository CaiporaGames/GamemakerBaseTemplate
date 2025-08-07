show_debug_message("✅ oGameController created — EventBus initialized");

// === CORE INITIALIZATION ===
scr_services_init();             // Create global.Services
scr_eventbus_init();             // ✅ Create global.EventBus BEFORE using it
scr_register_service("EventBus", global.EventBus); // ✅ Safe to register now

// === POOL SETUP ===
global.Pool = ds_map_create();  
scr_pool_create("bullet", oBullet, 50);
scr_register_service("Pool", global.Pool);

