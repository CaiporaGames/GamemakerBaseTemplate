// === CORE INITIALIZATION ===
scr_services_init();             // Create global.Services
scr_eventbus_init();             // Create global.EventBus
scr_register_service("EventBus", global.EventBus);

// === POOL SETUP ===
scr_pool_create("bullet", oBullet, 50);
scr_register_service("Pool", global.Pool);
