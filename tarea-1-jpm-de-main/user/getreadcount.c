#include "stat.h"
#include "user.h"
#include "fcntl.h"

typedef unsigned int uint;

int main(int argc, char *argv[]){
    int fd=open("testfile.txt", O_RDONLY);
    if (fd<0) {printf(1,"error, no existe el archivo testfile.txt, por favor crearlo porque se borra al hacer make clean\n");exit();}
    char buffer[100];
    read(fd,buffer,sizeof(buffer));
    read(fd,buffer,sizeof(buffer));
    read(fd,buffer,sizeof(buffer));
    read(fd,buffer,sizeof(buffer));
    printf(1,"la system call read() ha sido llamada %d veces\n",getreadcount());
    close(fd);
    exit();
}