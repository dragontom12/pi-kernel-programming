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
	{ 0xfddaf525, "__spi_register_driver" },
	{ 0x92997ed8, "_printk" },
	{ 0x1022dde5, "misc_deregister" },
	{ 0x9a7eed3a, "misc_register" },
	{ 0x4e9151e7, "kthread_create_on_node" },
	{ 0x44fc6687, "wake_up_process" },
	{ 0xb145c9f6, "kmalloc_caches" },
	{ 0x9038be66, "__kmalloc_cache_noprof" },
	{ 0xdcb764ad, "memset" },
	{ 0xb212f728, "spi_sync" },
	{ 0xf9a482f9, "msleep" },
	{ 0xebbb3bda, "driver_unregister" },
	{ 0x6ae375c7, "module_layout" },
};

MODULE_INFO(depends, "");

MODULE_ALIAS("of:N*T*Ccustom,mcp3008-adc");
MODULE_ALIAS("of:N*T*Ccustom,mcp3008-adcC*");

MODULE_INFO(srcversion, "2A80C7F0FE7C0B049BEE074");
