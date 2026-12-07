#include <linux/module.h>
#include <linux/pci.h>
#include <linux/kernel.h>


static int __init pcie_info_init(void)
{

    struct pci_dev *pdev = NULL;

    for_each_pci_dev(pdev)
    {

        pr_info("--------------------------------------------------------------------------\n");
        pr_info("PCIe name   : %s\n", pci_name(pdev));
        pr_info("Domain      : %04x\n", pci_domain_nr(pdev->bus));
        pr_info("Bus         : %02x\n", pdev->bus->number);
        pr_info("Device      : %02x\n", PCI_SLOT(pdev->devfn));
        pr_info("Function    : %x\n", PCI_FUNC(pdev->devfn));
        pr_info("Vendor ID   : 0x%04x\n", pdev->vendor);
        pr_info("Device ID   : 0x%04x\n", pdev->device);
        pr_info("Class       : 0x%06x\n", pdev->class);
        pr_info("IRQ         : %u\n", pdev->irq);


        for (int i = 0; i < PCI_STD_NUM_BARS; i++)
        {

            if(!pci_resource_flags(pdev,i))
                continue;

            pr_info("BAR : %d\n", i);
            pr_info("CPU Start : %llx\n", (u64)pci_resource_start(pdev,i));
            pr_info("CPU End : %llx\n", (u64)pci_resource_end(pdev,i));


        }


        u8 header_type;
        int bar_count;

        pci_read_config_byte(pdev, PCI_HEADER_TYPE,
                             &header_type);

        header_type &= 0x7f;

        switch (header_type) {
        case PCI_HEADER_TYPE_NORMAL:
            bar_count = 6;
            break;

        case PCI_HEADER_TYPE_BRIDGE:
            bar_count = 2;
            break;

        default:
            bar_count = 0;
            break;
        }

        for (int i = 0; i < bar_count; i++) {
            u32 bar;

            if (!pci_read_config_dword(
                        pdev,
                        PCI_BASE_ADDRESS_0 + i * 4,
                        &bar)) {
                pr_info("BAR%d Raw: 0x%08x\n", i, bar);
            }
        }


        u16 command;
        int ret;

        ret = pci_read_config_word(pdev, PCI_COMMAND, &command);

        if (!ret) {
            pr_info("PCI Command : 0x%04x\n", command);

            pr_info("IO Enable     : %d\n",
                    !!(command & PCI_COMMAND_IO));

            pr_info("Memory Enable : %d\n",
                    !!(command & PCI_COMMAND_MEMORY));

            pr_info("Bus Master    : %d\n",
                    !!(command & PCI_COMMAND_MASTER));
        }


        int msi_pos;
        int msix_pos;

        msi_pos = pci_find_capability(pdev, PCI_CAP_ID_MSI);

        msix_pos = pci_find_capability(pdev, PCI_CAP_ID_MSIX);

        pr_info("MSI Capability   : 0x%02x\n", msi_pos);
        pr_info("MSI-X Capability : 0x%02x\n", msix_pos);

        pr_info("MSI Enabled      : %d\n", pdev->msi_enabled);
        pr_info("MSI-X Enabled    : %d\n", pdev->msix_enabled);


        if (msix_pos) {
            u16 ctrl;
            u32 table;
            u32 pba;

            pci_read_config_word(pdev,
                                 msix_pos + PCI_MSIX_FLAGS,
                                 &ctrl);

            pci_read_config_dword(pdev,
                                  msix_pos + PCI_MSIX_TABLE,
                                  &table);

            pci_read_config_dword(pdev,
                                  msix_pos + PCI_MSIX_PBA,
                                  &pba);

            pr_info("MSI-X Control    : 0x%04x\n", ctrl);

            pr_info("MSI-X Table Size : %u\n",
                    (ctrl & PCI_MSIX_FLAGS_QSIZE) + 1);

            pr_info("MSI-X Table BAR  : %u\n",
                    table & PCI_MSIX_TABLE_BIR);

            pr_info("MSI-X Table Offset : 0x%08x\n",
                    table & PCI_MSIX_TABLE_OFFSET);

            pr_info("MSI-X PBA BAR    : %u\n",
                    pba & PCI_MSIX_PBA_BIR);

            pr_info("MSI-X PBA Offset : 0x%08x\n",
                    pba & PCI_MSIX_PBA_OFFSET);
        }

        if (pdev->msix_enabled) {
            int count = pci_msix_vec_count(pdev);

            pr_info("Supported MSI-X vectors: %d\n", count);
        }


    }



    return 0;
}


static void __exit pcie_info_exit(void)
{
}



module_init(pcie_info_init);
module_exit(pcie_info_exit);

MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("THOMAS PICE INFO DUMP");


