#include <linux/module.h>
#include <linux/miscdevice.h>
#include <linux/i2c.h>



static struct i2c_client *eeprom_client;

static int eeprom_open(struct inode *inode, struct file *file)
{
    return 0;
}

static int eeprom_release(struct inode *inode, struct file *file)
{
    return 0;

}

static int eeprom_hw_read(struct i2c_client *client, u16 offset, u8 *buf, u16 len)
{
#ifdef SINGLE_BYTE_OP
    for(int i=0; i < len; i++)
    {
        int ret = i2c_smbus_read_byte_data(client, offset+i);

        if(ret < 0 ) return ret;

        dev_info(&client->dev, "read : offset : 0x%04x, data : 0x%02x\n", offset+i, ret);
        buf[i] = ret;

    }
    return len;
#else
    u8 reg = (u8)offset;
    struct i2c_msg msg[]= {
        {
            .addr = client->addr,
            .flags = 0,
            .len = 1,
            .buf = &reg
        },
        {
            .addr = client->addr,
            .flags = I2C_M_RD,
            .len = len,
            .buf = buf
        }
    };

    int ret = i2c_transfer(client->adapter, msg, 2);

    if(ret < 0) return ret;

    if(ret != 2) return -EIO;

    return len;

#endif
}


static int eeprom_hw_write(struct i2c_client *client, u16 offset, u8 *buf, u16 len)
{

#ifdef SINGLE_BYTE_OP
    for(int i=0; i < len; i++)
    {
        int ret = i2c_smbus_write_byte_data(client, offset+i, buf[i]);

        if(ret < 0 ) return ret;

        dev_info(&client->dev, "write : offset : 0x%04x, data : 0x%02x\n", offset+i, buf[i]);

    }
    return len;

#else

    u8 *tx_buf = kmalloc(len+1, GFP_KERNEL);
    if(NULL == tx_buf) return -ENOMEM;

    tx_buf[0] = offset;

    memcpy(tx_buf+1, buf, len);

    struct i2c_msg msg[] = {
        {
            .addr = client->addr,
            .flags = 0,
            .len = len+1,
            .buf = tx_buf 
        }
    };


    int ret = i2c_transfer(client->adapter, msg, 1);

    kfree(tx_buf);

    if(ret < 0) return ret;

    if(ret != 1 ) return -EIO;

    return len;

#endif
}

static ssize_t eeprom_write(struct file *fp, const char __user *buf, size_t count, loff_t *ppos)
{
    char *tmp_buf = kmalloc(count, GFP_KERNEL);
    if(copy_from_user(tmp_buf, buf, count))
    {
        kfree(tmp_buf);
        return -EFAULT;
    }

    int ret = eeprom_hw_write(eeprom_client, *ppos, tmp_buf, count);

    *ppos += count;
    kfree(tmp_buf);
    return ret;
}
static ssize_t eeprom_read(struct file *fp, char __user *buf, size_t count, loff_t *ppos)
{
    char *tmp_buf = kmalloc(count, GFP_KERNEL);
    int ret = eeprom_hw_read(eeprom_client,*ppos, tmp_buf, count);

    if(ret < 0 ) return ret;
    if(copy_to_user(buf, tmp_buf, count))
        return -EFAULT;
    *ppos += count;

    kfree(tmp_buf);
    return ret;
}

#define EEPROM_SIZE (256)
static loff_t eeprom_llseek(struct file *fp, loff_t offset, int whence)
{
    return fixed_size_llseek(fp, offset, whence, EEPROM_SIZE);
}

static const struct of_device_id eeprom_of_match[] = {
    {.compatible = {"me,pico_eeorm"}},
    {}
};


static const struct file_operations eeprom_fops = {
    .owner = THIS_MODULE,
    .open = eeprom_open,
    .read = eeprom_read,
    .write = eeprom_write,
    .llseek  = eeprom_llseek,
    .release = eeprom_release
};


static struct miscdevice eeprom_device = {
    .minor = MISC_DYNAMIC_MINOR,
    .name = "pico_eeprom",
    .fops = &eeprom_fops
};

static const struct i2c_device_id eeprom_id[] = {
    {"pico_eeprom", 0},
    {}
};


static int eeprom_probe(struct i2c_client *client)
{
    eeprom_client = client;


    int ret = misc_register(&eeprom_device);
    if(ret)
    {
        printk("misc_register eeprom_deivce failed\n");
        return ret;
    }
    return 0;
}

static void eeprom_remove(struct i2c_client *client)
{
    misc_deregister(&eeprom_device);
    return;
}
static struct i2c_driver eeprom_driver = {
    .driver = {
        .name = "pico_eeprom",
        .of_match_table = eeprom_of_match,
    },
    .probe = eeprom_probe,
    .remove = eeprom_remove,
    .id_table = eeprom_id
};



module_i2c_driver(eeprom_driver);

MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("THOMAS PICO EEPROM DRIVER");

