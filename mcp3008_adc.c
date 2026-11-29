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
#include <linux/slab.h>
#include <linux/delay.h>



struct spi_device *g_spi;

struct task_struct *adc_task;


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

    misc_deregister(&mcp3008_adc_device);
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


static int adc_thread(void *data)
{

    while(!kthread_should_stop())
    {
        u8 *tx=NULL;
        u8 *rx=NULL;
        if(tx == NULL) tx = kmalloc(3, GFP_KERNEL);
        if(rx == NULL) rx = kmalloc(3, GFP_KERNEL);

        tx[0] = 0x01;
        tx[1] = 0x80;
        tx[2] = 0x00;
        struct spi_transfer xfer = {
            .tx_buf = tx,
            .rx_buf = rx,
            .len = 3,
            .speed_hz = 500000,
            .bits_per_word = 8
        };

        struct spi_message msg;
        spi_message_init(&msg);

        spi_message_add_tail(&xfer, &msg);

        spi_sync(g_spi, &msg);

        printk("TX : 0x%02x,0x%02x,0x%02x\n", tx[0], tx[1], tx[2]);
        printk("RX : 0x%02x,0x%02x,0x%02x\n", rx[0], rx[1], rx[2]);

        printk("ADC value : %d\n", ((rx[1]&0x3) << 8 ) + rx[2]);

        msleep(2000);
    }
    return 0;
}

static int mcp3008_adc_probe(struct spi_device *spi)
{



    printk("In mcp3008_adc_probe\n");

    int ret = misc_register(&mcp3008_adc_device);
    if (ret) {
        pr_err("mcp3008_adc_driver: registration failed: %d\n", ret);
        return ret;
    }
    g_spi = spi;


    adc_task = kthread_run(adc_thread, NULL, "adc thread");

    return 0;
}

static void mcp3008_adc_remove(struct spi_device *spi)
{
    printk("In mcp3008_adc_remove\n");
    kthread_stop();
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
