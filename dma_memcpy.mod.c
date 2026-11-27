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
	{ 0x92997ed8, "_printk" },
	{ 0xe2964344, "__wake_up" },
	{ 0x1022dde5, "misc_deregister" },
	{ 0x569027f0, "dma_release_channel" },
	{ 0x9a7eed3a, "misc_register" },
	{ 0xa65c6def, "alt_cb_patch_nops" },
	{ 0xee32bb29, "__dma_request_channel" },
	{ 0xf0fdf6cb, "__stack_chk_fail" },
	{ 0xb8342c83, "__kmalloc_noprof" },
	{ 0xd6edebf2, "pin_user_pages_fast" },
	{ 0xe8ee3455, "sg_alloc_table_from_pages_segment" },
	{ 0xed714e6c, "dma_map_sgtable" },
	{ 0x6ae375c7, "module_layout" },
};

MODULE_INFO(depends, "");


MODULE_INFO(srcversion, "408C0DA89EA3A8A88A0C836");
