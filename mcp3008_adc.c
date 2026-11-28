#include <linux/module.h>
#include <linux/miscdevice.h>
#include <linux/init.h>
#include <linux/kernel.h>
#include <linux/ioctl.h>
#include <linux/sched.h>
#include <linux/mm.h>
#include <linux/io.h>
#include <linux/dmaengine.h>
#include <linux/dma-mapping.h>
#include <linux/completion.h>
#include <linux/poll.h>
#include <linux/scatterlist.h>
#include <linux/kthread.h>
#include <linux/wait.h>
#include <linux/spi/spi.h>
#include <linux/of.h>

static int mcp3008_adc_open(struct inode *inode, struct file *file)
{
    return 0;
}

static ssize_t mcp3008_adc_read(struct file *file,
                               char __user *buf,
                               size_t count,
                               loff_t *ppos)
{
    return 0;
}

static int mcp3008_adc_release(struct inode *inode, struct file *file)
{

    return 0;
}


static const struct file_operations mcp3008_adc_fops = {
    .owner = THIS_MODULE,
    .open    = mcp3008_adc_open,
    .read    = mcp3008_adc_read,
    .release = mcp3008_adc_release
};                        


static struct miscdevice mcp3008_adc_device = {
    .minor = MISC_DYNAMIC_MINOR,
    .name  = "kernel_mcp3008_adc",
    .fops  = &mcp3008_adc_fops,
};

static int mcp3008_adc_probe(struct spi_device *spi)
{
    printk("In mcp3008_adc_probe\n");
    int ret = misc_register(&mcp3008_adc_device);
    if (ret) {
        pr_err("mcp3008_adc_driver: registration failed: %d\n", ret);
        return ret;
    }

    return 0;
}

static void mcp3008_adc_remove(struct spi_device *spi)
{
    printk("In mcp3008_adc_remove\n");
    misc_deregister(&mcp3008_adc_device);
    return ;
    
}

static const struct of_device_id mcp3008_adc_of_match[] = {
    {.compatible = "custom,mcp3008-adc"},
    {}
};

static struct spi_driver mcp3008_adc_driver = {
    .driver = {
         .name = "kernel_mcp3008_adc",
         .of_match_table = mcp3008_adc_of_match
    },
    .probe = mcp3008_adc_probe,
    .remove = mcp3008_adc_remove
};


MODULE_DEVICE_TABLE(of, mcp3008_adc_of_match);

module_spi_driver(mcp3008_adc_driver);

MODULE_LICENSE("GPL");
