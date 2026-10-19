#include <stdio.h>
#include <string.h>

int main(int argc, char **argv)
{
    if (argc == 2 && strcmp(argv[1], "--help") == 0) {
        puts("Fastcode YOLOv8n C skeleton");
        puts("Inference and weight loading are not implemented yet.");
        return 0;
    }
    fputs("Not implemented: C model inference and weight loading.\n", stderr);
    return 1;
}
