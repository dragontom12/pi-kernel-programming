#include <stdio.h>
#include <stdint.h>
#include <fcntl.h>
#include <unistd.h>

#define TEST_SIZE (100)
int main()
{
    uint8_t wdata[TEST_SIZE];
    uint8_t rdata[TEST_SIZE];



    int fd = open("/dev/pico_eeprom", O_RDWR);
    if(fd == -1)
    {
        printf("open /dev/pico_eeprom failec\n");
        return 0;
    }

    for(int i=0; i< TEST_SIZE; i++)
        wdata[i] = i;

    write(fd, wdata, TEST_SIZE/2);

    write(fd, wdata+(TEST_SIZE/2), TEST_SIZE/2);

    lseek(fd, 0 , SEEK_SET);
    read(fd, rdata, TEST_SIZE/2);
    for(int i=0; i< TEST_SIZE/2; i++)
    {
        printf("read offset : %d, data : %d\n", i,rdata[i]);
    }

    read(fd, rdata, TEST_SIZE/2);
    for(int i=0; i< TEST_SIZE/2; i++)
    {
        printf("read offset : %d, data : %d\n", i,rdata[i]);
    }

    close(fd);
    return 0;
}
