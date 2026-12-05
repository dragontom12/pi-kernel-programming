#include <linux/module.h>
#include <linux/if_arp.h>
#include <linux/if_ether.h>
#include <linux/skbuff.h>

#define ECPRI_ETHERTYPE 0xAEFE


static int ecpri_rx(struct sk_buff *skb, struct net_device *dev, struct packet_type *pt, struct net_device *orog_dev)
{
    const struct ethhdr *eth = (const struct ethhdr *) eth_hdr(skb);
    printk("eth->h_source : %pM , eth->h_dest : %pM\n", eth->h_source, eth->h_dest);
    return 0;
}

static struct packet_type ecpri_handler = {
    .func = ecpri_rx,
};


static int __init ecpri_rcv_init(void)
{
    printk("In ecpri_rcv_init\n");
    ecpri_handler.type = htons(ECPRI_ETHERTYPE);
    dev_add_pack(&ecpri_handler);

    return 0;
}


static void __exit ecpri_rcv_exit(void)
{
   printk("In ecpri_rcv_exit\n");
   dev_remove_pack(&ecpri_handler);

}



module_init(ecpri_rcv_init);
module_exit(ecpri_rcv_exit);

MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("EPCRI RECV TEST");
