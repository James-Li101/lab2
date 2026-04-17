#include <stdio.h>
#include <stdlib.h>
#include <ctype.h>

void process_file(FILE *fp) {
    int c;
    int in_word = 0;

    while ((c = fgetc(fp)) != EOF) {
        if (isalpha(c)) {
            putchar(c);
            in_word = 1;
        } else {
            if (in_word) {
                putchar('\n');
                in_word = 0;
            }
        }
    }
    if (in_word) {
        putchar('\n');
    }
}

int main(int argc, char *argv[]) {
    if (argc == 1) {
        process_file(stdin);
        return 0;
    }

    int exit_code = 0;

    for (int i = 1; i < argc; i++) {
        if (argv[i][0] == '-' && argv[i][1] == '\0') {
            process_file(stdin);
        } else {
            FILE *fp = fopen(argv[i], "r");
            if (fp == NULL) {
                fprintf(stderr, "words: could not open file '%s'\n", argv[i]);
                exit_code = 1;
                continue;
            }
            process_file(fp);
            fclose(fp);
        }
    }

    return exit_code;
}
