#include <linux/module.h>
#include <linux/export-internal.h>
#include <linux/compiler.h>

MODULE_INFO(name, KBUILD_MODNAME);

__visible struct module __this_module
__section(".gnu.linkonce.this_module") = {
	.name = KBUILD_MODNAME,
	.init = init_module,
#ifdef CONFIG_MODULE_UNLOAD
	.exit = cleanup_module,
#endif
	.arch = MODULE_ARCH_INIT,
};



static const struct modversion_info ____versions[]
__used __section("__versions") = {
	{ 0x6ccc3b3c, "__platform_driver_register" },
	{ 0x92997ed8, "_printk" },
	{ 0x7b8b4ad5, "devm_free_irq" },
	{ 0x03c12dfe, "cancel_work_sync" },
	{ 0x226ce04f, "gpiod_get_value_cansleep" },
	{ 0x109e2307, "devm_gpiod_get" },
	{ 0xe4d70205, "devm_kmalloc" },
	{ 0xb9e44c2b, "gpiod_to_irq" },
	{ 0x01d1bb3f, "devm_request_threaded_irq" },
	{ 0x37d36492, "platform_driver_unregister" },
	{ 0xb6c4379f, "system_percpu_wq" },
	{ 0xc5b6f236, "queue_work_on" },
	{ 0x6ae375c7, "module_layout" },
};

MODULE_INFO(depends, "");

MODULE_ALIAS("of:N*T*Ccustom,gpio-irq");
MODULE_ALIAS("of:N*T*Ccustom,gpio-irqC*");

MODULE_INFO(srcversion, "6D112540712E62574573C71");
