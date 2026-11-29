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
#include <linux/of.h>
#include <linux/slab.h>
#include <linux/delay.h>
#include <linux/platform_device.h>
#include <linux/gpio/consumer.h>
#include <linux/interrupt.h>


struct task_struct *gpio_task;

static struct miscdevice gpio_handle_device;



static int gpio_handle_open(struct inode *inode, struct file *file)
{
    return 0;
}

static ssize_t gpio_handle_read(struct file *file,
                                char __user *buf,
                                size_t count,
                                loff_t *ppos)
{
    return 0;
}

static int gpio_handle_release(struct inode *inode, struct file *file)
{

    misc_deregister(&gpio_handle_device);

    return 0;
}


static const struct file_operations gpio_handle_fops = {
    .owner = THIS_MODULE,
    .open    = gpio_handle_open,
    .read    = gpio_handle_read,
    .release = gpio_handle_release
};



static struct miscdevice gpio_handle_device = {
    .minor = MISC_DYNAMIC_MINOR,
    .name  = "kernel_gpio_handle",
    .fops  = &gpio_handle_fops,
};

#if 0

static int gpio_thread(void *data)
{

    struct gpio_desc *gpio_desc = (struct gpio_desc *)data;

    while(!kthread_should_stop())
    {
        int value = gpiod_get_value_cansleep(gpio_desc);

        printk("GPIO 17 : %u\n", value);
        msleep(2000);
    }
    return 0;
}

#endif

static irqreturn_t gpio_irq_handler(int irq, void *dev_id)
{
   struct gpio_desc *gpio_desc = (struct gpio_desc *)(dev_id);

   int value = gpiod_get_value_cansleep(gpio_desc);
   printk("GPIO 17 : %u\n", value);
   return IRQ_HANDLED;

}

static int gpio_handle_probe(struct platform_device *pdev)
{

    static struct gpio_desc *gpio_desc;
    
    printk("In gpio_handle_probe\n");

    gpio_desc = devm_gpiod_get(&pdev->dev, "input", GPIOD_IN);

    if(IS_ERR(gpio_desc))
    {
        return PTR_ERR(gpio_desc);
    } 
    
  
#if 0 
    gpio_task = kthread_run(gpio_thread, gpio_desc, "gpio thread");

    if(IS_ERR(gpio_task))
    {
        return PTR_ERR(gpio_task);
    } 
    
#endif

    int irq = gpiod_to_irq(gpio_desc);
    printk("gpio irq number : %d\n", irq);
    
    int ret = devm_request_irq(&pdev->dev, irq, gpio_irq_handler, IRQF_TRIGGER_RISING, "gpio_irq", gpio_desc);
    if(ret) return ret;

    return 0;
}

static void gpio_handle_remove(struct platform_device *pdev)
{
    printk("In gpio_handle_remove\n");
    kthread_stop(gpio_task);
    return ;

}

static const struct of_device_id gpio_handle_of_match[] = {
    {.compatible = "custom,gpio-irq"},
    {}
};

static struct platform_driver gpio_handle_driver = {
    .driver = {
        .name = "kernel_gpio_handle",
        .of_match_table = gpio_handle_of_match
    },
    .probe = gpio_handle_probe,
    .remove = gpio_handle_remove
};


MODULE_DEVICE_TABLE(of, gpio_handle_of_match);

module_platform_driver(gpio_handle_driver);

MODULE_LICENSE("GPL");
