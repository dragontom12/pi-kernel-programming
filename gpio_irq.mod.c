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
	{ 0x72600410, "__platform_driver_register" },
	{ 0x92997ed8, "_printk" },
	{ 0x73a1a456, "devm_free_irq" },
	{ 0x03c12dfe, "cancel_work_sync" },
	{ 0xb43f9365, "ktime_get" },
	{ 0xf4b2aff7, "gpiod_get_value_cansleep" },
	{ 0x6c9df0a5, "devm_gpiod_get" },
	{ 0x8c94ceb1, "devm_kmalloc" },
	{ 0xe0998232, "gpiod_to_irq" },
	{ 0xa47322af, "devm_request_threaded_irq" },
	{ 0xacee945c, "platform_driver_unregister" },
	{ 0xb6c4379f, "system_percpu_wq" },
	{ 0xc5b6f236, "queue_work_on" },
	{ 0x57e3225c, "module_layout" },
};

MODULE_INFO(depends, "");

MODULE_ALIAS("of:N*T*Ccustom,gpio-irq");
MODULE_ALIAS("of:N*T*Ccustom,gpio-irqC*");

MODULE_INFO(srcversion, "9474E247B6017A83A043FB0");
