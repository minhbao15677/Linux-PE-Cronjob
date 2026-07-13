#include <stdlib.h>

int main(void) {
    system("cat /var/backups/data.txt > /var/backups/data_copy.txt");
    return 0;
}
