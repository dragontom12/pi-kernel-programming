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
	{ 0xb0c3824c, "i2c_register_driver" },
	{ 0x4c3d7103, "misc_deregister" },
	{ 0xb68bd2c7, "fixed_size_llseek" },
	{ 0x923a8dcb, "misc_register" },
	{ 0x92997ed8, "_printk" },
	{ 0xba9a0957, "i2c_del_driver" },
	{ 0xb8342c83, "__kmalloc_noprof" },
	{ 0xdcb764ad, "memset" },
	{ 0x4829a47e, "memcpy" },
	{ 0xf8f59a4a, "i2c_transfer" },
	{ 0x037a0cba, "kfree" },
	{ 0x12a4e128, "__arch_copy_from_user" },
	{ 0xf0fdf6cb, "__stack_chk_fail" },
	{ 0x6cbbfc54, "__arch_copy_to_user" },
	{ 0x57e3225c, "module_layout" },
};

MODULE_INFO(depends, "");


MODULE_INFO(srcversion, "06E46E8EFFE048ACAF2C453");
