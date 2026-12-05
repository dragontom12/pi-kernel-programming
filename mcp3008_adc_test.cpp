#include <stdio.h>
#include <stdint.h>
#include <fcntl.h>
#include <unistd.h>

int main()
{
    uint16_t sample;

    int fd = open("/dev/kernel_mcp3008_adc", O_RDONLY);
    if(fd == -1)
    {
        printf("open /dev/kernel_mcp3008_adc failec\n");
        return 0;
    }
    while(sizeof(uint16_t) == read(fd, &sample, sizeof(sample)))
    {
        printf("adc sample : %u\n", sample);
    }
    
    close(fd);
    return 0;
}
