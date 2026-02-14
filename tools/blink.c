#include <sys/time.h>
#include <sys/types.h>
#include <unistd.h>

int main(int argc, char *argv[]) {
    struct timeval tv;
    long us;

    if (argc < 2) return 1;

    us = atol(argv[1]);

    tv.tv_sec = us / 1000000;
    tv.tv_usec = us % 1000000;

    select(0, NULL, NULL, NULL, &tv);

    return 0;
}
