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
	{ 0xeba051ee, "__spi_register_driver" },
	{ 0x92997ed8, "_printk" },
	{ 0x8628e7ea, "kthread_stop" },
	{ 0x4c3d7103, "misc_deregister" },
	{ 0x923a8dcb, "misc_register" },
	{ 0x90b407c7, "kthread_create_on_node" },
	{ 0x5b84010e, "wake_up_process" },
	{ 0xb3f7646e, "kthread_should_stop" },
	{ 0xcb2a52f1, "kmalloc_caches" },
	{ 0x3bf09988, "__kmalloc_cache_noprof" },
	{ 0xdcb764ad, "memset" },
	{ 0x35dbe3f9, "spi_sync" },
	{ 0xf9a482f9, "msleep" },
	{ 0xf0fdf6cb, "__stack_chk_fail" },
	{ 0xe58d8b6b, "driver_unregister" },
	{ 0x6cbbfc54, "__arch_copy_to_user" },
	{ 0x57e3225c, "module_layout" },
};

MODULE_INFO(depends, "");

MODULE_ALIAS("of:N*T*Ccustom,mcp3008-adc");
MODULE_ALIAS("of:N*T*Ccustom,mcp3008-adcC*");

MODULE_INFO(srcversion, "91E0B75CC1FB5DD5752DF24");
