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


struct sg_table src_sgt;
struct sg_table dst_sgt;

static struct task_struct *dma_thread;
static int dma_thread_func(void *data);
 

static struct dma_chan  *dma_chan;
//static int my_dma_memcpy(struct page  *dst_page, struct page *src_page);
static int my_dma_memcpy(int mem_count);
static __poll_t dmamemcpy_poll(struct file *file, poll_table *wait);
static DECLARE_WAIT_QUEUE_HEAD(dmamemcpy_wait);
static DECLARE_WAIT_QUEUE_HEAD(dma_thread_wait);
static DECLARE_COMPLETION(dma_completion);

void my_dma_callback(void *param);
static int gmem_count=0;
bool dma_request_pending=false;
bool dma_done=false;
#define MAX_TOTAL_TEST_COUNT (10)
static int total_test_count = 0;
#define SET_MEM_SRC_ADDR _IOR('m', 1, unsigned int)
#define SET_MEM_DST_ADDR _IOR('m', 2, unsigned int)
#define SET_MEM_COUNT    _IOR('m', 3, unsigned int)

static int dmamemcpy_open(struct inode *inode, struct file *file)
{
    return 0;
}

static int dmamemcpy_release(struct inode *inode, struct file *file)
{

    return 0;
}


static __poll_t dmamemcpy_poll(struct file *file, poll_table *wait)
{
    /* Register the wait queue BEFORE checking readiness. */
    poll_wait(file, &dmamemcpy_wait, wait);
    if(READ_ONCE(dma_done) == true)
    {
       printk("*************** In dmamemcpy_poll , return POLLIN\n");
       return POLLIN;
    }
    else 
       return 0;

}

static int dma_thread_func(void *data)
{
    while(!kthread_should_stop())
    {
printk("******************* IN dma_thread_func, gmem_count=%d\n", gmem_count);
        wait_event_interruptible(dma_thread_wait, READ_ONCE(dma_request_pending) | kthread_should_stop());

        if(!READ_ONCE(dma_request_pending)) continue;
        while(READ_ONCE(total_test_count) <= MAX_TOTAL_TEST_COUNT)
        {
            reinit_completion(&dma_completion);
            WRITE_ONCE(total_test_count, total_test_count+1);
            my_dma_memcpy(gmem_count);
            wait_for_completion(&dma_completion);
        }
 
        WRITE_ONCE(dma_request_pending, false);    
    } 
    return 0;
}

static long dmamemcpy_ioctl(struct file *file,
                          unsigned int cmd,
                          unsigned long arg)
{

    struct task_struct *task = current;
    struct mm_struct *mm = task->mm;
    static phys_addr_t src_phys_addr;
    static phys_addr_t dst_phys_addr;
    static struct page **src_pages = NULL;
    static struct page **dst_pages = NULL;
    int ret;
    printk("arg : 0x%lx\n", arg);
    printk("task name : %s\n", task->comm); 
    printk("task pid : %d\n", task->pid); 
    printk("task mm : %p\n", mm);
    if(mm) printk("mm->pgd %p\n", mm->pgd);

    switch (cmd) {
    case SET_MEM_SRC_ADDR:
printk("SET_MEM_SRC_ADDR case\n");
       if(src_pages == NULL)
           src_pages = kmalloc(gmem_count * sizeof(struct page *), GFP_KERNEL);
       ret = pin_user_pages_fast(arg, gmem_count, 0, src_pages);
       sg_alloc_table_from_pages(&src_sgt, src_pages, gmem_count, 0, gmem_count*PAGE_SIZE, GFP_KERNEL);
//       src_phys_addr = page_to_phys(src_page);
//       printk("src phys_addr : 0x%llx\n", src_phys_addr); 
       break;

    case SET_MEM_DST_ADDR:
printk("SET_MEM_DST_ADDR case\n");
       if(dst_pages == NULL)
           dst_pages = kmalloc(gmem_count * sizeof(struct page *), GFP_KERNEL);
       ret = pin_user_pages_fast(arg, gmem_count, FOLL_WRITE, dst_pages);
       sg_alloc_table_from_pages(&dst_sgt, dst_pages, gmem_count, 0, gmem_count*PAGE_SIZE, GFP_KERNEL);
//       dst_phys_addr = page_to_phys(dst_page);
//       printk("memcpy by dma from 0x%llx to 0x%llx\n", src_phys_addr, dst_phys_addr);
//       my_dma_memcpy(dst_page, src_page);
//       my_dma_memcpy(gmem_count);
         WRITE_ONCE(dma_request_pending, true);
         wake_up_interruptible(&dma_thread_wait);

       break;

    case SET_MEM_COUNT:
       gmem_count = arg;
       printk("total memory count for copy : %d\n", gmem_count);
       break;
 
    }
    return 0;
}

void my_dma_callback(void *param)
{
   printk("dma memcpy is done\n");
   complete(&dma_completion);

   if(READ_ONCE(total_test_count) > MAX_TOTAL_TEST_COUNT)
   {
        WRITE_ONCE(dma_done, true); 
        wake_up_interruptible(&dmamemcpy_wait);
        WRITE_ONCE(total_test_count, 0);
   }
}

//static int my_dma_memcpy(struct page  *dst_page, struct page *src_page)
static int my_dma_memcpy(int mem_count)
{
   struct device *dev;
   dma_addr_t src_dma;
   dma_addr_t dst_dma;
   struct dma_async_tx_descriptor *desc;

   dev = dmaengine_get_dma_device(dma_chan);

//   src_dma = dma_map_page(dev, src_page, 0, PAGE_SIZE, DMA_TO_DEVICE);
//   dst_dma = dma_map_page(dev, dst_page, 0, PAGE_SIZE, DMA_FROM_DEVICE);

   dma_map_sgtable(dev, &src_sgt, DMA_TO_DEVICE, 0);
   dma_map_sgtable(dev, &dst_sgt, DMA_FROM_DEVICE, 0);
   struct scatterlist *src_sg = src_sgt.sgl;
   struct scatterlist *dst_sg = dst_sgt.sgl;
   unsigned int src_offset = 0;
   unsigned int dst_offset = 0;
   size_t remaining = mem_count * PAGE_SIZE;
   size_t len;
   int dump_count = 0;
   while(remaining > 0)
   {
      len = min(sg_dma_len(src_sg)- src_offset , sg_dma_len(dst_sg)- dst_offset);
      len = min(len, remaining);

    //  desc = dmaengine_prep_dma_memcpy(dma_chan, dst_dma, src_dma, PAGE_SIZE, DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
      desc = dmaengine_prep_dma_memcpy(dma_chan, sg_dma_address(dst_sg)+dst_offset, sg_dma_address(src_sg)+src_offset, PAGE_SIZE, DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
if(dump_count++ < 2)
{
//   printk("move data from 0x%llx to 0x%llx\n", sg_dma_address(src_sg)+src_offset, sg_dma_address(dst_sg)+dst_offset);
}
      if(len == remaining)
          desc->callback = my_dma_callback;
//   desc->callback_parm = done;
      dma_cookie_t cookie = dmaengine_submit(desc);
      src_offset += len;
      dst_offset += len;
      remaining -= len;
      if(sg_dma_len(src_sg) == src_offset)
      {
           src_sg = sg_next(src_sg);
           src_offset = 0; 
      }

      if(sg_dma_len(dst_sg) == dst_offset)
      {
           dst_sg = sg_next(dst_sg);
           dst_offset = 0; 
      }


   }
   dma_async_issue_pending(dma_chan);


   return 0;

}
static int  my_dma_request(void)
{
    dma_cap_mask_t mask;
    dma_cap_zero(mask);
    dma_cap_set(DMA_MEMCPY, mask);
    dma_chan = dma_request_channel(mask, NULL, NULL);

    if(!dma_chan)
    {
        printk("can't alloc dma channel\n");
        return -ENODEV;

    }
    printk("dma chan name : %s \n", dma_chan_name(dma_chan));
    return 0; 
}

static const struct file_operations dmamemcpy_fops = {
    .owner = THIS_MODULE,
    .open    = dmamemcpy_open,
    .release = dmamemcpy_release,
    .unlocked_ioctl = dmamemcpy_ioctl,
    .poll = dmamemcpy_poll
};                        


static struct miscdevice dmamemcpy_device = {
    .minor = MISC_DYNAMIC_MINOR,
    .name  = "kernel_dmamemcpy",
    .fops  = &dmamemcpy_fops,
};


static int __init my_init(void)
{
    printk("In my_init\n");

    int ret = misc_register(&dmamemcpy_device);
    if (ret) {
        pr_err("dmamemcpy_driver: registration failed: %d\n", ret);
        return ret;
    }
    my_dma_request();

    dma_thread = kthread_run(dma_thread_func, NULL, "my_dma_thread");

    return 0;
}


static void __exit my_exit(void)
{
    printk("In my_exit\n");
    misc_deregister(&dmamemcpy_device);
    dma_release_channel(dma_chan);
    return ;
}


module_init(my_init);
module_exit(my_exit);

MODULE_LICENSE("GPL");
