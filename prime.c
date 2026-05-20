
#include <stdio.h>
#include <unistd.h>

int isPrime(int n) {
    if (n < 2)
        return 0;

    for (int i = 2; i * i <= n; i++) {
        if (n % i == 0)
            return 0;
    }

    return 1;
}

int main() {
    int pid = getpid();

    printf("Current Process PID = %d\n", pid);

    if (isPrime(pid))
        printf("PID is Prime\n");
    else
        printf("PID is Not Prime\n");

    return 0;
}