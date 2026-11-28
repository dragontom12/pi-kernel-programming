#include <stdio.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/ioctl.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <poll.h>
#include <vector>

#define SET_MEM_SRC_ADDR _IOR('m', 1, unsigned int)
#define SET_MEM_DST_ADDR _IOR('m', 2, unsigned int)
#define SET_MEM_COUNT    _IOR('m', 3, unsigned int)

using namespace std;
int main()
{

    int fd = open("/dev/kernel_dmamemcpy", O_RDONLY);
    if(fd < 0 )
    { 
       perror("open failed\n");
    }
    printf("fd = %d\n", fd);
    void *src_addr;
    void *dst_addr;

    int total_count = 10000;
    size_t page_size = sysconf(_SC_PAGESIZE);
    size_t size = page_size * total_count;
    printf("page_size = %zu\n",page_size);
    vector<char> test_pattern = {0x11,0x22,0x33,0x44};
    for(auto &n : test_pattern)
         n++;
    vector<char>test_pattern2 = {0xaa,0xbb,0xcc,0xdd};
//    for(const auto &n : test_pattern2)
//         n++;
//    for(auto const &n : test_pattern2)
//         n++;
    int ret = posix_memalign(&src_addr, page_size, size);
    int ret2 = posix_memalign(&dst_addr, page_size, size);

    char *ptr = (char *)src_addr;
    for(auto n : test_pattern)
         *ptr++ = n;

    ptr = (char *)(src_addr + page_size);
    for(auto n : test_pattern2)
         *ptr++ = n;

    if(ioctl(fd, SET_MEM_COUNT, total_count) == -1)
    {
       perror("ioctl SET_MEM_COUNT failed\n");
    }

    if(ioctl(fd, SET_MEM_SRC_ADDR, src_addr) == -1)
    {
       perror("ioctl SET_MEM_SRC_ADDR failed\n");
    }
    if(ioctl(fd, SET_MEM_DST_ADDR, dst_addr) == -1)
    {
       perror("ioctl SET_MEM_DST_ADDR failed\n");
    }


    struct pollfd pfd = {
       .fd = fd,
       .events = POLLIN
    };


    while(1)
    {
       ret = poll(&pfd, 1, -1);
       if(ret < 0) 
       {
           printf("wait for dma to finish...\n");
           usleep(1000);
           continue;
       }
       if(pfd.revents & POLLIN) 
       {
          printf("dma done\n");
          break;
       }
    }



//    while(1) {sleep(1);}
    close(fd);
    /* I need to give memory src, dest to kernel, but the src, dest is virtual address, how does the linux kernel use that ?  */
    /* so I need to ask kernel alloc memory for me? when user use this program, it use dma_memcpy api , the parameter is same as glib memcpy */
    /* so user will alloc the src and dest memory using malloc or fix array, these are vitaul address */
    /* how the kernel module can use these virtual address and move data by dma */    
    return 0;
}
