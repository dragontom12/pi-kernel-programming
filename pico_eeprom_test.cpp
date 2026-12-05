#include <stdio.h>
#include <stdint.h>
#include <fcntl.h>
#include <unistd.h>

#define TEST_SIZE (10)
int main()
{
    uint8_t edata;

    int fd = open("/dev/pico_eeprom", O_RDONLY);
    if(fd == -1)
    {
        printf("open /dev/pico_eeprom failec\n");
        return 0;
    }

    for(int i=0; i< TEST_SIZE; i++)
        write(fd, &i, 1);


    for(int i=0; i< TEST_SIZE; i++)
    {
        read(fd, &edata, 1);
        printf("read offset : %d, data : %d\n", i,edata);
    }

    close(fd);
    return 0;
}
