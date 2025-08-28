#include "types.h"
#include "stat.h"
#include "user.h"
#include "fcntl.h"

#define O_CREATE 0x200
#define O_TRUNC  0x400
#define MAX_ARGS 10
char buf[100];

char* my_strcat(char* dest, const char* src) {
    char* ptr = dest + strlen(dest);
    while (*src != '\0') {
        *ptr++ = *src++;
    }
    *ptr = '\0';
    return dest;
}

char* my_strtok(char* str, const char* delim) {
    static char* last;
    if (str == 0) str = last;
    if (str == 0) return 0;

    while (*str && (*str == *delim)) str++;
    if (*str == 0) return 0;

    char* start = str;
    while (*str && (*str != *delim)) str++;

    if (*str) {
        *str = 0;
        last = str + 1;
    } else {
        last = 0;
    }
    return start;
}

char* my_strchr(const char *str, int c) {
    while (*str) {
        if (*str == (char)c) return (char*)str;
        str++;
    }
    return 0;
}

int my_strncmp(const char *s1, const char *s2, int n) {
    while (n && *s1 && (*s1 == *s2)) {
        s1++;
        s2++;
        n--;
    }
    return (n == 0) ? 0 : *(unsigned char *)s1 - *(unsigned char *)s2;
}

void echo(char *input) {
    input += 5; 
    char *redirect = my_strchr(input, '>');
    if (redirect) {
        *redirect++ = 0;
        while (*redirect == ' ') redirect++;
        int saved_stdout = dup(1);
        int fd = open(redirect, O_WRONLY | O_CREATE | O_TRUNC);
        if (fd < 0) {
            printf(1, "Could not open %s :(\n", redirect);
            return;
        }
        close(1);
        dup(fd);
        close(fd);
        printf(1, "%s", input);
        close(1);
        dup(saved_stdout);
        close(saved_stdout);
    } else {
        write(1, input, strlen(input));
    }
    write(1, "\n", 1);
}

void run_command(char *command) {
    while (*command == ' ') command++; 
    if (*command == '\0') return;      

    char *input_file = 0;  
    char *output_file = 0;  
    char *pipe_pos = 0; 
    char *input_redirect = my_strchr(command, '<');
    char *output_redirect = my_strchr(command, '>');
    pipe_pos = my_strchr(command, '|');

    // Handle input redirection
    if (input_redirect && (!pipe_pos || input_redirect < pipe_pos)) {
        *input_redirect = '\0';
        input_file = input_redirect + 1;
        while (*input_file == ' ') input_file++;
        char *end = input_file;
        while (*end && *end != ' ' && *end != '>') end++;
        *end = '\0';
    }

    // Handle output redirection
    if (output_redirect && (!pipe_pos || output_redirect < pipe_pos)) {
        *output_redirect = '\0';
        output_file = output_redirect + 1;
        while (*output_file == ' ') output_file++;
        char *end = output_file;
        while (*end && *end != ' ') end++;
        *end = '\0';
    }

    // Handle pipe
    if (pipe_pos) {
        *pipe_pos = '\0';
        char *second_command = pipe_pos + 1;
        while (*second_command == ' ') second_command++;
        int p[2];
        if (pipe(p) < 0) {
            printf(1, "Error creating pipe\n");
            return;
        }

        // First child process
        if (fork() == 0) {
            close(1);
            dup(p[1]);
            close(p[0]);
            close(p[1]);
            if (input_file) {
                close(0);
                open(input_file, O_RDONLY);
            }
            run_command(command);
            exit();
        }

        // Second child process
        if (fork() == 0) {
            close(0);
            dup(p[0]);
            close(p[0]);
            close(p[1]);
            if (output_file) {
                close(1);
                open(output_file, O_WRONLY | O_CREATE | O_TRUNC);
            }
            run_command(second_command);
            exit();
        }
        close(p[0]);
        close(p[1]);
        wait();
        wait();
        return;
    }

    // Parallel execution handling
    char *amp_pos = my_strchr(command, '&');
    if (amp_pos) {
        *amp_pos = '\0'; 
        amp_pos++;
        
        if (fork() == 0) {
            run_command(command);
            exit();
        }

        while (*amp_pos == ' ') amp_pos++;
        run_command(amp_pos);
        return;
    }

    int stdin_copy = -1, stdout_copy = -1;

    // Set up input redirection
    if (input_file) {
        stdin_copy = dup(0);
        close(0);
        if (open(input_file, O_RDONLY) < 0) {
            printf(1, "Could not open %s :(\n", input_file);
            dup(stdin_copy);
            close(stdin_copy);
            return;
        }
    }

    // Set up output redirection
    if (output_file) {
        stdout_copy = dup(1);
        close(1);
        if (open(output_file, O_WRONLY | O_CREATE | O_TRUNC) < 0) {
            printf(1, "Could not open %s :(\n", output_file);
            if (stdin_copy != -1) {
                dup(stdin_copy);
                close(stdin_copy);
            }
            dup(stdout_copy);
            close(stdout_copy);
            return;
        }
    }

    // Execute command
    if (my_strncmp(command, "echo ", 5) == 0) {
        echo(command);
    } else {
        char *args[MAX_ARGS];
        int i = 0;
        char *token = my_strtok(command, " ");
        while (token != 0 && i < MAX_ARGS - 1) {
            args[i++] = token;
            token = my_strtok(0, " ");
        }
        args[i] = 0;
        char fullpath[50] = "";
        my_strcat(fullpath, args[0]);

        if (fork() == 0) {
            exec(fullpath, args);
            printf(1, "exec of %s failed\n", fullpath);
            exit();
        } else {
            wait();
        }
    }

    // Restore standard input and output
    if (stdin_copy != -1) {
        close(0);
        dup(stdin_copy);
        close(stdin_copy);
    }
    if (stdout_copy != -1) {
        close(1);
        dup(stdout_copy);
        close(stdout_copy);
    }
}

int isatty(int fd) {
    struct stat st;
    if (fstat(fd, &st) < 0) {
        return 0;  // If fstat fails, assume it's not a terminal
    }
    return (st.type == T_DEV);  // T_DEV indicates a device file (which could be a terminal)
}

int main(void) {
    int test_mode = 0;
    if (!isatty(0)) test_mode = 1;
    int exit_condition = 1;
    while (exit_condition) {
        if (!test_mode)printf(1, "(: ");
        memset(buf, 0, sizeof(buf));
        gets(buf, sizeof(buf));
        if (buf[0] == 0) break;

        for (int i = 0; buf[i] != '\0'; i++) {
            if (buf[i] == '\\' && buf[i+1] == 'n') {
                buf[i] = ';';
                for (int j = i+1; buf[j] != '\0'; j++) buf[j] = buf[j+1]; 
            }
        }
        char *end = buf + strlen(buf) - 1;
        while (end >= buf && (*end == '\n' || *end == '\r')) *end-- = '\0';

        char *command = buf;
        int first_command = 1;

        while (command != 0) {
            char *next_command = my_strchr(command, ';');
            if (next_command) {
                *next_command = 0;
                next_command++;
            }
            if (my_strncmp(command, "exit", 4) == 0) {
                exit_condition--;
            } else {
                run_command(command);
                if (next_command && !first_command) {
                    printf(1, "\n");
                }
            }
            command = next_command;
            first_command = 0;
        }

        while (wait() > 0);
    }
    exit();
}