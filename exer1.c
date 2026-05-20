
#include <stdio.h>
#include <unistd.h>
#include <stdlib.h>

int main() {
    pid_t pid;

    pid = fork();

    if (pid == -1) {
        printf("Fork failed\n");
        return 1;
    }

    if (pid == 0) {
        // Child process
        for (int i = 1; i <= 6; i++) {
            printf("Child: my PID = %d, my parent PID = %d\n", getpid(), getppid());
            sleep(2);
        }
    } else {
        // Parent process
        printf("Parent: my PID = %d, child PID = %d\n", getpid(), pid);
        sleep(5);
        printf("Parent is ending now\n");
    }

    return 0;
}