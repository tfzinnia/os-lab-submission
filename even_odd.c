
#include <stdio.h>
#include <unistd.h>

int main() {
    int pid = getpid();

    printf("Current Process PID = %d\n", pid);

    if (pid % 2 == 0)
        printf("PID is Even\n");
    else
        printf("PID is Odd\n");

    return 0;
}