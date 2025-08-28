
user/_nsh:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00000000 <main>:
        dup(stdout_copy);
        close(stdout_copy);
    }
}

int main(void) {
       0:	8d 4c 24 04          	lea    0x4(%esp),%ecx
       4:	83 e4 f0             	and    $0xfffffff0,%esp
       7:	ff 71 fc             	pushl  -0x4(%ecx)
       a:	55                   	push   %ebp
       b:	89 e5                	mov    %esp,%ebp
       d:	57                   	push   %edi
       e:	56                   	push   %esi
    int exit_condition = 1;
       f:	be 01 00 00 00       	mov    $0x1,%esi
int main(void) {
      14:	53                   	push   %ebx
      15:	51                   	push   %ecx
      16:	83 ec 18             	sub    $0x18,%esp
      19:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    while (exit_condition) {
      20:	85 f6                	test   %esi,%esi
      22:	0f 84 c2 01 00 00    	je     1ea <main+0x1ea>
        printf(1, "(: ");
      28:	83 ec 08             	sub    $0x8,%esp
      2b:	68 e4 11 00 00       	push   $0x11e4
      30:	6a 01                	push   $0x1
      32:	e8 f9 0d 00 00       	call   e30 <printf>
        memset(buf, 0, sizeof(buf));
      37:	83 c4 0c             	add    $0xc,%esp
      3a:	6a 64                	push   $0x64
      3c:	6a 00                	push   $0x0
      3e:	68 00 16 00 00       	push   $0x1600
      43:	e8 e8 0a 00 00       	call   b30 <memset>
        gets(buf, sizeof(buf));
      48:	5a                   	pop    %edx
      49:	59                   	pop    %ecx
      4a:	6a 64                	push   $0x64
      4c:	68 00 16 00 00       	push   $0x1600
      51:	e8 3a 0b 00 00       	call   b90 <gets>

        for (int i = 0; buf[i] != '\0'; i++) {
      56:	0f b6 0d 00 16 00 00 	movzbl 0x1600,%ecx
      5d:	83 c4 10             	add    $0x10,%esp
      60:	31 c0                	xor    %eax,%eax
      62:	84 c9                	test   %cl,%cl
      64:	75 10                	jne    76 <main+0x76>
      66:	eb 58                	jmp    c0 <main+0xc0>
      68:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
      6f:	90                   	nop
      70:	84 d2                	test   %dl,%dl
      72:	74 4c                	je     c0 <main+0xc0>
      74:	89 d1                	mov    %edx,%ecx
            if (buf[i] == '\\' && buf[i+1] == 'n') {
      76:	83 c0 01             	add    $0x1,%eax
      79:	0f b6 90 00 16 00 00 	movzbl 0x1600(%eax),%edx
      80:	80 f9 5c             	cmp    $0x5c,%cl
      83:	75 eb                	jne    70 <main+0x70>
      85:	80 fa 6e             	cmp    $0x6e,%dl
      88:	75 e6                	jne    70 <main+0x70>
                buf[i] = ';';
      8a:	c6 80 ff 15 00 00 3b 	movb   $0x3b,0x15ff(%eax)
                for (int j = i+1; buf[j] != '\0'; j++) buf[j] = buf[j+1]; 
      91:	89 c2                	mov    %eax,%edx
      93:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
      97:	90                   	nop
      98:	0f b6 8a 01 16 00 00 	movzbl 0x1601(%edx),%ecx
      9f:	83 c2 01             	add    $0x1,%edx
      a2:	88 8a ff 15 00 00    	mov    %cl,0x15ff(%edx)
      a8:	84 c9                	test   %cl,%cl
      aa:	75 ec                	jne    98 <main+0x98>
        for (int i = 0; buf[i] != '\0'; i++) {
      ac:	0f b6 90 00 16 00 00 	movzbl 0x1600(%eax),%edx
      b3:	84 d2                	test   %dl,%dl
      b5:	75 bd                	jne    74 <main+0x74>
      b7:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
      be:	66 90                	xchg   %ax,%ax
            }
        }
        char *end = buf + strlen(buf) - 1;
      c0:	83 ec 0c             	sub    $0xc,%esp
      c3:	68 00 16 00 00       	push   $0x1600
      c8:	e8 33 0a 00 00       	call   b00 <strlen>
        while (end >= buf && (*end == '\n' || *end == '\r')) *end-- = '\0';
      cd:	83 c4 10             	add    $0x10,%esp
        char *end = buf + strlen(buf) - 1;
      d0:	05 ff 15 00 00       	add    $0x15ff,%eax
        while (end >= buf && (*end == '\n' || *end == '\r')) *end-- = '\0';
      d5:	3d 00 16 00 00       	cmp    $0x1600,%eax
      da:	73 12                	jae    ee <main+0xee>
      dc:	eb 1d                	jmp    fb <main+0xfb>
      de:	66 90                	xchg   %ax,%ax
      e0:	83 e8 01             	sub    $0x1,%eax
      e3:	c6 40 01 00          	movb   $0x0,0x1(%eax)
      e7:	3d 00 16 00 00       	cmp    $0x1600,%eax
      ec:	72 0d                	jb     fb <main+0xfb>
      ee:	0f b6 10             	movzbl (%eax),%edx
      f1:	80 fa 0a             	cmp    $0xa,%dl
      f4:	74 ea                	je     e0 <main+0xe0>
      f6:	80 fa 0d             	cmp    $0xd,%dl
      f9:	74 e5                	je     e0 <main+0xe0>

        if (buf[0] == 0) continue;
      fb:	0f b6 15 00 16 00 00 	movzbl 0x1600,%edx
     102:	84 d2                	test   %dl,%dl
     104:	0f 84 16 ff ff ff    	je     20 <main+0x20>
        char *command = buf;
        int first_command = 1;
     10a:	c7 45 e4 01 00 00 00 	movl   $0x1,-0x1c(%ebp)
        char *command = buf;
     111:	b9 00 16 00 00       	mov    $0x1600,%ecx
     116:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     11d:	8d 76 00             	lea    0x0(%esi),%esi
    while (*str) {
     120:	89 cb                	mov    %ecx,%ebx
     122:	89 d0                	mov    %edx,%eax
     124:	eb 11                	jmp    137 <main+0x137>
     126:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     12d:	8d 76 00             	lea    0x0(%esi),%esi
     130:	0f b6 03             	movzbl (%ebx),%eax
     133:	84 c0                	test   %al,%al
     135:	74 79                	je     1b0 <main+0x1b0>
        if (*str == (char)c) return (char*)str;
     137:	89 df                	mov    %ebx,%edi
        str++;
     139:	83 c3 01             	add    $0x1,%ebx
        if (*str == (char)c) return (char*)str;
     13c:	3c 3b                	cmp    $0x3b,%al
     13e:	75 f0                	jne    130 <main+0x130>

        while (command != 0) {
            char *next_command = my_strchr(command, ';');
            if (next_command) {
                *next_command = 0;
     140:	c6 07 00             	movb   $0x0,(%edi)
    while (n && *s1 && (*s1 == *s2)) {
     143:	0f b6 11             	movzbl (%ecx),%edx
     146:	89 cf                	mov    %ecx,%edi
     148:	b8 df 11 00 00       	mov    $0x11df,%eax
     14d:	eb 04                	jmp    153 <main+0x153>
     14f:	90                   	nop
     150:	0f b6 17             	movzbl (%edi),%edx
     153:	84 d2                	test   %dl,%dl
     155:	74 61                	je     1b8 <main+0x1b8>
     157:	38 10                	cmp    %dl,(%eax)
     159:	75 5d                	jne    1b8 <main+0x1b8>
        s2++;
     15b:	83 c0 01             	add    $0x1,%eax
        s1++;
     15e:	83 c7 01             	add    $0x1,%edi
    while (n && *s1 && (*s1 == *s2)) {
     161:	3d e3 11 00 00       	cmp    $0x11e3,%eax
     166:	75 e8                	jne    150 <main+0x150>
                next_command++;
            }
            if (my_strncmp(command, "exit", 4) == 0) {
                exit_condition--;
     168:	83 ee 01             	sub    $0x1,%esi
        while (command != 0) {
     16b:	85 db                	test   %ebx,%ebx
     16d:	74 21                	je     190 <main+0x190>
    while (*str) {
     16f:	0f b6 13             	movzbl (%ebx),%edx
     172:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
     179:	84 d2                	test   %dl,%dl
     17b:	74 04                	je     181 <main+0x181>
     17d:	89 d9                	mov    %ebx,%ecx
     17f:	eb 9f                	jmp    120 <main+0x120>
            } else {
                run_command(command);
     181:	83 ec 0c             	sub    $0xc,%esp
     184:	53                   	push   %ebx
     185:	e8 f6 02 00 00       	call   480 <run_command>
     18a:	83 c4 10             	add    $0x10,%esp
     18d:	8d 76 00             	lea    0x0(%esi),%esi
            }
            command = next_command;
            first_command = 0;
        }

        while (wait() > 0);
     190:	e8 46 0b 00 00       	call   cdb <wait>
     195:	85 c0                	test   %eax,%eax
     197:	0f 8e 83 fe ff ff    	jle    20 <main+0x20>
     19d:	e8 39 0b 00 00       	call   cdb <wait>
     1a2:	85 c0                	test   %eax,%eax
     1a4:	7f ea                	jg     190 <main+0x190>
     1a6:	e9 75 fe ff ff       	jmp    20 <main+0x20>
     1ab:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
     1af:	90                   	nop
     1b0:	31 db                	xor    %ebx,%ebx
     1b2:	eb 92                	jmp    146 <main+0x146>
     1b4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
            if (my_strncmp(command, "exit", 4) == 0) {
     1b8:	0f b6 00             	movzbl (%eax),%eax
     1bb:	38 07                	cmp    %al,(%edi)
     1bd:	74 a9                	je     168 <main+0x168>
                run_command(command);
     1bf:	83 ec 0c             	sub    $0xc,%esp
     1c2:	51                   	push   %ecx
     1c3:	e8 b8 02 00 00       	call   480 <run_command>
                if (next_command && !first_command) {
     1c8:	83 c4 10             	add    $0x10,%esp
     1cb:	85 db                	test   %ebx,%ebx
     1cd:	74 c1                	je     190 <main+0x190>
     1cf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
     1d2:	85 c0                	test   %eax,%eax
     1d4:	75 95                	jne    16b <main+0x16b>
                    printf(1, "\n");
     1d6:	83 ec 08             	sub    $0x8,%esp
     1d9:	68 ac 11 00 00       	push   $0x11ac
     1de:	6a 01                	push   $0x1
     1e0:	e8 4b 0c 00 00       	call   e30 <printf>
     1e5:	83 c4 10             	add    $0x10,%esp
     1e8:	eb 85                	jmp    16f <main+0x16f>
    }
    exit();
     1ea:	e8 e4 0a 00 00       	call   cd3 <exit>
     1ef:	90                   	nop

000001f0 <my_strcat>:
char* my_strcat(char* dest, const char* src) {
     1f0:	55                   	push   %ebp
     1f1:	89 e5                	mov    %esp,%ebp
     1f3:	56                   	push   %esi
     1f4:	53                   	push   %ebx
     1f5:	8b 75 08             	mov    0x8(%ebp),%esi
     1f8:	8b 5d 0c             	mov    0xc(%ebp),%ebx
    char* ptr = dest + strlen(dest);
     1fb:	83 ec 0c             	sub    $0xc,%esp
     1fe:	56                   	push   %esi
     1ff:	e8 fc 08 00 00       	call   b00 <strlen>
    while (*src != '\0') {
     204:	0f b6 13             	movzbl (%ebx),%edx
     207:	83 c4 10             	add    $0x10,%esp
    char* ptr = dest + strlen(dest);
     20a:	01 f0                	add    %esi,%eax
    while (*src != '\0') {
     20c:	84 d2                	test   %dl,%dl
     20e:	74 0f                	je     21f <my_strcat+0x2f>
        *ptr++ = *src++;
     210:	83 c3 01             	add    $0x1,%ebx
     213:	88 10                	mov    %dl,(%eax)
     215:	83 c0 01             	add    $0x1,%eax
    while (*src != '\0') {
     218:	0f b6 13             	movzbl (%ebx),%edx
     21b:	84 d2                	test   %dl,%dl
     21d:	75 f1                	jne    210 <my_strcat+0x20>
    *ptr = '\0';
     21f:	c6 00 00             	movb   $0x0,(%eax)
}
     222:	8d 65 f8             	lea    -0x8(%ebp),%esp
     225:	89 f0                	mov    %esi,%eax
     227:	5b                   	pop    %ebx
     228:	5e                   	pop    %esi
     229:	5d                   	pop    %ebp
     22a:	c3                   	ret    
     22b:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
     22f:	90                   	nop

00000230 <my_strtok>:
char* my_strtok(char* str, const char* delim) {
     230:	55                   	push   %ebp
     231:	89 e5                	mov    %esp,%ebp
     233:	56                   	push   %esi
     234:	8b 45 08             	mov    0x8(%ebp),%eax
     237:	53                   	push   %ebx
    if (str == 0) str = last;
     238:	85 c0                	test   %eax,%eax
     23a:	74 7c                	je     2b8 <my_strtok+0x88>
    while (*str && (*str == *delim)) str++;
     23c:	0f b6 10             	movzbl (%eax),%edx
     23f:	84 d2                	test   %dl,%dl
     241:	74 55                	je     298 <my_strtok+0x68>
     243:	8b 4d 0c             	mov    0xc(%ebp),%ecx
     246:	0f b6 19             	movzbl (%ecx),%ebx
     249:	eb 10                	jmp    25b <my_strtok+0x2b>
     24b:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
     24f:	90                   	nop
     250:	0f b6 50 01          	movzbl 0x1(%eax),%edx
     254:	83 c0 01             	add    $0x1,%eax
     257:	84 d2                	test   %dl,%dl
     259:	74 3d                	je     298 <my_strtok+0x68>
     25b:	38 d3                	cmp    %dl,%bl
     25d:	74 f1                	je     250 <my_strtok+0x20>
    while (*str && (*str != *delim)) str++;
     25f:	0f b6 08             	movzbl (%eax),%ecx
     262:	89 c2                	mov    %eax,%edx
     264:	84 c9                	test   %cl,%cl
     266:	75 0f                	jne    277 <my_strtok+0x47>
     268:	eb 36                	jmp    2a0 <my_strtok+0x70>
     26a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
     270:	0f b6 0a             	movzbl (%edx),%ecx
     273:	84 c9                	test   %cl,%cl
     275:	74 29                	je     2a0 <my_strtok+0x70>
     277:	89 d6                	mov    %edx,%esi
     279:	83 c2 01             	add    $0x1,%edx
     27c:	38 cb                	cmp    %cl,%bl
     27e:	75 f0                	jne    270 <my_strtok+0x40>
        *str = 0;
     280:	c6 06 00             	movb   $0x0,(%esi)
        last = str + 1;
     283:	89 15 64 16 00 00    	mov    %edx,0x1664
     289:	89 c2                	mov    %eax,%edx
}
     28b:	5b                   	pop    %ebx
     28c:	89 d0                	mov    %edx,%eax
     28e:	5e                   	pop    %esi
     28f:	5d                   	pop    %ebp
     290:	c3                   	ret    
     291:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    if (str == 0) return 0;
     298:	31 d2                	xor    %edx,%edx
}
     29a:	5b                   	pop    %ebx
     29b:	5e                   	pop    %esi
     29c:	89 d0                	mov    %edx,%eax
     29e:	5d                   	pop    %ebp
     29f:	c3                   	ret    
        last = 0;
     2a0:	c7 05 64 16 00 00 00 	movl   $0x0,0x1664
     2a7:	00 00 00 
     2aa:	89 c2                	mov    %eax,%edx
}
     2ac:	5b                   	pop    %ebx
     2ad:	89 d0                	mov    %edx,%eax
     2af:	5e                   	pop    %esi
     2b0:	5d                   	pop    %ebp
     2b1:	c3                   	ret    
     2b2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    if (str == 0) str = last;
     2b8:	a1 64 16 00 00       	mov    0x1664,%eax
    if (str == 0) return 0;
     2bd:	31 d2                	xor    %edx,%edx
     2bf:	85 c0                	test   %eax,%eax
     2c1:	0f 85 75 ff ff ff    	jne    23c <my_strtok+0xc>
     2c7:	eb c2                	jmp    28b <my_strtok+0x5b>
     2c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

000002d0 <my_strchr>:
char* my_strchr(const char *str, int c) {
     2d0:	55                   	push   %ebp
     2d1:	89 e5                	mov    %esp,%ebp
     2d3:	8b 45 08             	mov    0x8(%ebp),%eax
    while (*str) {
     2d6:	0f b6 10             	movzbl (%eax),%edx
     2d9:	84 d2                	test   %dl,%dl
     2db:	74 23                	je     300 <my_strchr+0x30>
        if (*str == (char)c) return (char*)str;
     2dd:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
     2e1:	eb 10                	jmp    2f3 <my_strchr+0x23>
     2e3:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
     2e7:	90                   	nop
    while (*str) {
     2e8:	0f b6 50 01          	movzbl 0x1(%eax),%edx
        str++;
     2ec:	83 c0 01             	add    $0x1,%eax
    while (*str) {
     2ef:	84 d2                	test   %dl,%dl
     2f1:	74 0d                	je     300 <my_strchr+0x30>
        if (*str == (char)c) return (char*)str;
     2f3:	38 d1                	cmp    %dl,%cl
     2f5:	75 f1                	jne    2e8 <my_strchr+0x18>
}
     2f7:	5d                   	pop    %ebp
     2f8:	c3                   	ret    
     2f9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    return 0;
     300:	31 c0                	xor    %eax,%eax
}
     302:	5d                   	pop    %ebp
     303:	c3                   	ret    
     304:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     30b:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
     30f:	90                   	nop

00000310 <my_strncmp>:
int my_strncmp(const char *s1, const char *s2, int n) {
     310:	55                   	push   %ebp
     311:	89 e5                	mov    %esp,%ebp
     313:	56                   	push   %esi
     314:	8b 55 10             	mov    0x10(%ebp),%edx
    while (n && *s1 && (*s1 == *s2)) {
     317:	8b 45 0c             	mov    0xc(%ebp),%eax
int my_strncmp(const char *s1, const char *s2, int n) {
     31a:	53                   	push   %ebx
     31b:	8b 4d 08             	mov    0x8(%ebp),%ecx
    while (n && *s1 && (*s1 == *s2)) {
     31e:	8d 34 10             	lea    (%eax,%edx,1),%esi
     321:	85 d2                	test   %edx,%edx
     323:	75 19                	jne    33e <my_strncmp+0x2e>
     325:	eb 31                	jmp    358 <my_strncmp+0x48>
     327:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     32e:	66 90                	xchg   %ax,%ax
     330:	38 da                	cmp    %bl,%dl
     332:	75 14                	jne    348 <my_strncmp+0x38>
        s2++;
     334:	83 c0 01             	add    $0x1,%eax
        s1++;
     337:	83 c1 01             	add    $0x1,%ecx
    while (n && *s1 && (*s1 == *s2)) {
     33a:	39 f0                	cmp    %esi,%eax
     33c:	74 1a                	je     358 <my_strncmp+0x48>
     33e:	0f b6 11             	movzbl (%ecx),%edx
     341:	0f b6 18             	movzbl (%eax),%ebx
     344:	84 d2                	test   %dl,%dl
     346:	75 e8                	jne    330 <my_strncmp+0x20>
    return (n == 0) ? 0 : *(unsigned char *)s1 - *(unsigned char *)s2;
     348:	0f b6 c2             	movzbl %dl,%eax
     34b:	29 d8                	sub    %ebx,%eax
}
     34d:	5b                   	pop    %ebx
     34e:	5e                   	pop    %esi
     34f:	5d                   	pop    %ebp
     350:	c3                   	ret    
     351:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     358:	5b                   	pop    %ebx
    return (n == 0) ? 0 : *(unsigned char *)s1 - *(unsigned char *)s2;
     359:	31 c0                	xor    %eax,%eax
}
     35b:	5e                   	pop    %esi
     35c:	5d                   	pop    %ebp
     35d:	c3                   	ret    
     35e:	66 90                	xchg   %ax,%ax

00000360 <echo>:
void echo(char *input) {
     360:	55                   	push   %ebp
     361:	89 e5                	mov    %esp,%ebp
     363:	57                   	push   %edi
     364:	56                   	push   %esi
     365:	53                   	push   %ebx
     366:	83 ec 1c             	sub    $0x1c,%esp
     369:	8b 45 08             	mov    0x8(%ebp),%eax
    input += 5; 
     36c:	8d 70 05             	lea    0x5(%eax),%esi
    while (*str) {
     36f:	0f b6 40 05          	movzbl 0x5(%eax),%eax
     373:	84 c0                	test   %al,%al
     375:	0f 84 dd 00 00 00    	je     458 <echo+0xf8>
     37b:	89 f3                	mov    %esi,%ebx
     37d:	eb 09                	jmp    388 <echo+0x28>
     37f:	90                   	nop
     380:	84 c0                	test   %al,%al
     382:	0f 84 d0 00 00 00    	je     458 <echo+0xf8>
        if (*str == (char)c) return (char*)str;
     388:	89 c2                	mov    %eax,%edx
     38a:	89 d9                	mov    %ebx,%ecx
    while (*str) {
     38c:	0f b6 43 01          	movzbl 0x1(%ebx),%eax
        str++;
     390:	83 c3 01             	add    $0x1,%ebx
        if (*str == (char)c) return (char*)str;
     393:	80 fa 3e             	cmp    $0x3e,%dl
     396:	75 e8                	jne    380 <echo+0x20>
        *redirect++ = 0;
     398:	c6 01 00             	movb   $0x0,(%ecx)
        while (*redirect == ' ') redirect++;
     39b:	3c 20                	cmp    $0x20,%al
     39d:	75 09                	jne    3a8 <echo+0x48>
     39f:	90                   	nop
     3a0:	83 c3 01             	add    $0x1,%ebx
     3a3:	80 3b 20             	cmpb   $0x20,(%ebx)
     3a6:	74 f8                	je     3a0 <echo+0x40>
        int saved_stdout = dup(1);
     3a8:	83 ec 0c             	sub    $0xc,%esp
     3ab:	6a 01                	push   $0x1
     3ad:	e8 99 09 00 00       	call   d4b <dup>
     3b2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
        int fd = open(redirect, O_WRONLY | O_CREATE | O_TRUNC);
     3b5:	58                   	pop    %eax
     3b6:	5a                   	pop    %edx
     3b7:	68 01 06 00 00       	push   $0x601
     3bc:	53                   	push   %ebx
     3bd:	e8 51 09 00 00       	call   d13 <open>
        if (fd < 0) {
     3c2:	83 c4 10             	add    $0x10,%esp
        int fd = open(redirect, O_WRONLY | O_CREATE | O_TRUNC);
     3c5:	89 c7                	mov    %eax,%edi
        if (fd < 0) {
     3c7:	85 c0                	test   %eax,%eax
     3c9:	78 6d                	js     438 <echo+0xd8>
        close(1);
     3cb:	83 ec 0c             	sub    $0xc,%esp
     3ce:	6a 01                	push   $0x1
     3d0:	e8 26 09 00 00       	call   cfb <close>
        dup(fd);
     3d5:	89 3c 24             	mov    %edi,(%esp)
     3d8:	e8 6e 09 00 00       	call   d4b <dup>
        close(fd);
     3dd:	89 3c 24             	mov    %edi,(%esp)
     3e0:	e8 16 09 00 00       	call   cfb <close>
        printf(1, "%s", input);
     3e5:	83 c4 0c             	add    $0xc,%esp
     3e8:	56                   	push   %esi
     3e9:	68 ae 11 00 00       	push   $0x11ae
     3ee:	6a 01                	push   $0x1
     3f0:	e8 3b 0a 00 00       	call   e30 <printf>
        close(1);
     3f5:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
     3fc:	e8 fa 08 00 00       	call   cfb <close>
        dup(saved_stdout);
     401:	8b 7d e4             	mov    -0x1c(%ebp),%edi
     404:	89 3c 24             	mov    %edi,(%esp)
     407:	e8 3f 09 00 00       	call   d4b <dup>
        close(saved_stdout);
     40c:	89 3c 24             	mov    %edi,(%esp)
     40f:	e8 e7 08 00 00       	call   cfb <close>
     414:	83 c4 10             	add    $0x10,%esp
    write(1, "\n", 1);
     417:	83 ec 04             	sub    $0x4,%esp
     41a:	6a 01                	push   $0x1
     41c:	68 ac 11 00 00       	push   $0x11ac
     421:	6a 01                	push   $0x1
     423:	e8 cb 08 00 00       	call   cf3 <write>
     428:	83 c4 10             	add    $0x10,%esp
}
     42b:	8d 65 f4             	lea    -0xc(%ebp),%esp
     42e:	5b                   	pop    %ebx
     42f:	5e                   	pop    %esi
     430:	5f                   	pop    %edi
     431:	5d                   	pop    %ebp
     432:	c3                   	ret    
     433:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
     437:	90                   	nop
            printf(1, "Could not open %s :(\n", redirect);
     438:	83 ec 04             	sub    $0x4,%esp
     43b:	53                   	push   %ebx
     43c:	68 98 11 00 00       	push   $0x1198
     441:	6a 01                	push   $0x1
     443:	e8 e8 09 00 00       	call   e30 <printf>
            return;
     448:	83 c4 10             	add    $0x10,%esp
}
     44b:	8d 65 f4             	lea    -0xc(%ebp),%esp
     44e:	5b                   	pop    %ebx
     44f:	5e                   	pop    %esi
     450:	5f                   	pop    %edi
     451:	5d                   	pop    %ebp
     452:	c3                   	ret    
     453:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
     457:	90                   	nop
        write(1, input, strlen(input));
     458:	83 ec 0c             	sub    $0xc,%esp
     45b:	56                   	push   %esi
     45c:	e8 9f 06 00 00       	call   b00 <strlen>
     461:	83 c4 0c             	add    $0xc,%esp
     464:	50                   	push   %eax
     465:	56                   	push   %esi
     466:	6a 01                	push   $0x1
     468:	e8 86 08 00 00       	call   cf3 <write>
     46d:	83 c4 10             	add    $0x10,%esp
     470:	eb a5                	jmp    417 <echo+0xb7>
     472:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     479:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00000480 <run_command>:
void run_command(char *command) {
     480:	55                   	push   %ebp
     481:	89 e5                	mov    %esp,%ebp
     483:	57                   	push   %edi
     484:	56                   	push   %esi
     485:	53                   	push   %ebx
     486:	83 ec 7c             	sub    $0x7c,%esp
     489:	8b 75 08             	mov    0x8(%ebp),%esi
    while (*command == ' ') command++; 
     48c:	0f b6 06             	movzbl (%esi),%eax
     48f:	eb 0e                	jmp    49f <run_command+0x1f>
     491:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     498:	0f b6 46 01          	movzbl 0x1(%esi),%eax
     49c:	83 c6 01             	add    $0x1,%esi
     49f:	3c 20                	cmp    $0x20,%al
     4a1:	74 f5                	je     498 <run_command+0x18>
    if (*command == '\0') return;      
     4a3:	84 c0                	test   %al,%al
     4a5:	0f 84 0e 01 00 00    	je     5b9 <run_command+0x139>
    while (*str) {
     4ab:	0f b6 1e             	movzbl (%esi),%ebx
     4ae:	89 d8                	mov    %ebx,%eax
     4b0:	84 db                	test   %bl,%bl
     4b2:	0f 84 55 03 00 00    	je     80d <run_command+0x38d>
     4b8:	89 f2                	mov    %esi,%edx
     4ba:	89 d9                	mov    %ebx,%ecx
     4bc:	eb 11                	jmp    4cf <run_command+0x4f>
     4be:	66 90                	xchg   %ax,%ax
     4c0:	0f b6 4a 01          	movzbl 0x1(%edx),%ecx
        str++;
     4c4:	83 c2 01             	add    $0x1,%edx
    while (*str) {
     4c7:	84 c9                	test   %cl,%cl
     4c9:	0f 84 61 01 00 00    	je     630 <run_command+0x1b0>
        if (*str == (char)c) return (char*)str;
     4cf:	80 f9 3c             	cmp    $0x3c,%cl
     4d2:	75 ec                	jne    4c0 <run_command+0x40>
    return 0;
     4d4:	89 f7                	mov    %esi,%edi
     4d6:	89 d9                	mov    %ebx,%ecx
     4d8:	eb 15                	jmp    4ef <run_command+0x6f>
     4da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    while (*str) {
     4e0:	0f b6 4f 01          	movzbl 0x1(%edi),%ecx
        str++;
     4e4:	83 c7 01             	add    $0x1,%edi
    while (*str) {
     4e7:	84 c9                	test   %cl,%cl
     4e9:	0f 84 51 01 00 00    	je     640 <run_command+0x1c0>
        if (*str == (char)c) return (char*)str;
     4ef:	80 f9 3e             	cmp    $0x3e,%cl
     4f2:	75 ec                	jne    4e0 <run_command+0x60>
    return 0;
     4f4:	89 f1                	mov    %esi,%ecx
     4f6:	eb 17                	jmp    50f <run_command+0x8f>
     4f8:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     4ff:	90                   	nop
    while (*str) {
     500:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
        str++;
     504:	83 c1 01             	add    $0x1,%ecx
    while (*str) {
     507:	84 db                	test   %bl,%bl
     509:	0f 84 b9 00 00 00    	je     5c8 <run_command+0x148>
        if (*str == (char)c) return (char*)str;
     50f:	80 fb 7c             	cmp    $0x7c,%bl
     512:	75 ec                	jne    500 <run_command+0x80>
    if (input_redirect && (!pipe_pos || input_redirect < pipe_pos)) {
     514:	85 d2                	test   %edx,%edx
     516:	0f 84 70 04 00 00    	je     98c <run_command+0x50c>
     51c:	39 ca                	cmp    %ecx,%edx
     51e:	0f 82 8e 02 00 00    	jb     7b2 <run_command+0x332>
    if (output_redirect && (!pipe_pos || output_redirect < pipe_pos)) {
     524:	85 ff                	test   %edi,%edi
     526:	0f 84 59 04 00 00    	je     985 <run_command+0x505>
     52c:	39 cf                	cmp    %ecx,%edi
     52e:	0f 92 c0             	setb   %al
    char *input_file = 0;  
     531:	31 db                	xor    %ebx,%ebx
    if (output_redirect && (!pipe_pos || output_redirect < pipe_pos)) {
     533:	84 c0                	test   %al,%al
     535:	0f 85 15 01 00 00    	jne    650 <run_command+0x1d0>
    char *output_file = 0;  
     53b:	31 ff                	xor    %edi,%edi
        while (*second_command == ' ') second_command++;
     53d:	80 79 01 20          	cmpb   $0x20,0x1(%ecx)
        *pipe_pos = '\0';
     541:	c6 01 00             	movb   $0x0,(%ecx)
        char *second_command = pipe_pos + 1;
     544:	8d 51 01             	lea    0x1(%ecx),%edx
        while (*second_command == ' ') second_command++;
     547:	75 0f                	jne    558 <run_command+0xd8>
     549:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     550:	83 c2 01             	add    $0x1,%edx
     553:	80 3a 20             	cmpb   $0x20,(%edx)
     556:	74 f8                	je     550 <run_command+0xd0>
        if (pipe(p) < 0) {
     558:	83 ec 0c             	sub    $0xc,%esp
     55b:	8d 45 b4             	lea    -0x4c(%ebp),%eax
     55e:	89 55 84             	mov    %edx,-0x7c(%ebp)
     561:	50                   	push   %eax
     562:	e8 7c 07 00 00       	call   ce3 <pipe>
     567:	83 c4 10             	add    $0x10,%esp
     56a:	8b 55 84             	mov    -0x7c(%ebp),%edx
     56d:	85 c0                	test   %eax,%eax
     56f:	0f 88 a1 03 00 00    	js     916 <run_command+0x496>
     575:	89 55 84             	mov    %edx,-0x7c(%ebp)
        if (fork() == 0) {
     578:	e8 4e 07 00 00       	call   ccb <fork>
     57d:	8b 55 84             	mov    -0x7c(%ebp),%edx
     580:	85 c0                	test   %eax,%eax
     582:	0f 84 0f 04 00 00    	je     997 <run_command+0x517>
     588:	89 55 84             	mov    %edx,-0x7c(%ebp)
        if (fork() == 0) {
     58b:	e8 3b 07 00 00       	call   ccb <fork>
     590:	85 c0                	test   %eax,%eax
     592:	0f 84 85 04 00 00    	je     a1d <run_command+0x59d>
        close(p[0]);
     598:	83 ec 0c             	sub    $0xc,%esp
     59b:	ff 75 b4             	pushl  -0x4c(%ebp)
     59e:	e8 58 07 00 00       	call   cfb <close>
        close(p[1]);
     5a3:	59                   	pop    %ecx
     5a4:	ff 75 b8             	pushl  -0x48(%ebp)
     5a7:	e8 4f 07 00 00       	call   cfb <close>
        wait();
     5ac:	e8 2a 07 00 00       	call   cdb <wait>
        wait();
     5b1:	e8 25 07 00 00       	call   cdb <wait>
        return;
     5b6:	83 c4 10             	add    $0x10,%esp
}
     5b9:	8d 65 f4             	lea    -0xc(%ebp),%esp
     5bc:	5b                   	pop    %ebx
     5bd:	5e                   	pop    %esi
     5be:	5f                   	pop    %edi
     5bf:	5d                   	pop    %ebp
     5c0:	c3                   	ret    
     5c1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    if (input_redirect && (!pipe_pos || input_redirect < pipe_pos)) {
     5c8:	85 d2                	test   %edx,%edx
     5ca:	0f 85 e0 01 00 00    	jne    7b0 <run_command+0x330>
    if (output_redirect && (!pipe_pos || output_redirect < pipe_pos)) {
     5d0:	85 ff                	test   %edi,%edi
     5d2:	75 73                	jne    647 <run_command+0x1c7>
    char *output_file = 0;  
     5d4:	31 d2                	xor    %edx,%edx
     5d6:	89 f3                	mov    %esi,%ebx
     5d8:	eb 11                	jmp    5eb <run_command+0x16b>
     5da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    while (*str) {
     5e0:	0f b6 03             	movzbl (%ebx),%eax
     5e3:	84 c0                	test   %al,%al
     5e5:	0f 84 b5 00 00 00    	je     6a0 <run_command+0x220>
        if (*str == (char)c) return (char*)str;
     5eb:	89 d9                	mov    %ebx,%ecx
        str++;
     5ed:	83 c3 01             	add    $0x1,%ebx
        if (*str == (char)c) return (char*)str;
     5f0:	3c 26                	cmp    $0x26,%al
     5f2:	75 ec                	jne    5e0 <run_command+0x160>
        *amp_pos = '\0'; 
     5f4:	c6 01 00             	movb   $0x0,(%ecx)
     5f7:	89 4d 84             	mov    %ecx,-0x7c(%ebp)
        if (fork() == 0) {
     5fa:	e8 cc 06 00 00       	call   ccb <fork>
     5ff:	85 c0                	test   %eax,%eax
     601:	0f 84 d3 03 00 00    	je     9da <run_command+0x55a>
        while (*amp_pos == ' ') amp_pos++;
     607:	8b 4d 84             	mov    -0x7c(%ebp),%ecx
     60a:	0f b6 41 01          	movzbl 0x1(%ecx),%eax
     60e:	3c 20                	cmp    $0x20,%al
     610:	75 11                	jne    623 <run_command+0x1a3>
     612:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
     618:	0f b6 43 01          	movzbl 0x1(%ebx),%eax
     61c:	83 c3 01             	add    $0x1,%ebx
     61f:	3c 20                	cmp    $0x20,%al
     621:	74 f5                	je     618 <run_command+0x198>
void run_command(char *command) {
     623:	89 de                	mov    %ebx,%esi
     625:	e9 75 fe ff ff       	jmp    49f <run_command+0x1f>
     62a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return 0;
     630:	31 d2                	xor    %edx,%edx
     632:	e9 9d fe ff ff       	jmp    4d4 <run_command+0x54>
     637:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     63e:	66 90                	xchg   %ax,%ax
     640:	31 ff                	xor    %edi,%edi
     642:	e9 ad fe ff ff       	jmp    4f4 <run_command+0x74>
    char *input_file = 0;  
     647:	31 db                	xor    %ebx,%ebx
    return 0;
     649:	31 c9                	xor    %ecx,%ecx
     64b:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
     64f:	90                   	nop
        while (*output_file == ' ') output_file++;
     650:	0f b6 47 01          	movzbl 0x1(%edi),%eax
        *output_redirect = '\0';
     654:	c6 07 00             	movb   $0x0,(%edi)
        output_file = output_redirect + 1;
     657:	8d 57 01             	lea    0x1(%edi),%edx
        while (*output_file == ' ') output_file++;
     65a:	3c 20                	cmp    $0x20,%al
     65c:	75 0d                	jne    66b <run_command+0x1eb>
     65e:	66 90                	xchg   %ax,%ax
     660:	0f b6 42 01          	movzbl 0x1(%edx),%eax
     664:	83 c2 01             	add    $0x1,%edx
     667:	3c 20                	cmp    $0x20,%al
     669:	74 f5                	je     660 <run_command+0x1e0>
        while (*end && *end != ' ') end++;
     66b:	a8 df                	test   $0xdf,%al
     66d:	89 d0                	mov    %edx,%eax
     66f:	74 0f                	je     680 <run_command+0x200>
     671:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     678:	83 c0 01             	add    $0x1,%eax
     67b:	f6 00 df             	testb  $0xdf,(%eax)
     67e:	75 f8                	jne    678 <run_command+0x1f8>
        *end = '\0';
     680:	c6 00 00             	movb   $0x0,(%eax)
     683:	89 df                	mov    %ebx,%edi
    if (pipe_pos) {
     685:	85 c9                	test   %ecx,%ecx
     687:	0f 85 7e 03 00 00    	jne    a0b <run_command+0x58b>
     68d:	0f b6 1e             	movzbl (%esi),%ebx
    while (*str) {
     690:	89 d8                	mov    %ebx,%eax
     692:	84 db                	test   %bl,%bl
     694:	0f 85 3c ff ff ff    	jne    5d6 <run_command+0x156>
     69a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    int stdin_copy = -1, stdout_copy = -1;
     6a0:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
    if (input_file) {
     6a5:	85 ff                	test   %edi,%edi
     6a7:	74 33                	je     6dc <run_command+0x25c>
        stdin_copy = dup(0);
     6a9:	83 ec 0c             	sub    $0xc,%esp
     6ac:	89 55 84             	mov    %edx,-0x7c(%ebp)
     6af:	6a 00                	push   $0x0
     6b1:	e8 95 06 00 00       	call   d4b <dup>
        close(0);
     6b6:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
        stdin_copy = dup(0);
     6bd:	89 c3                	mov    %eax,%ebx
        close(0);
     6bf:	e8 37 06 00 00       	call   cfb <close>
        if (open(input_file, O_RDONLY) < 0) {
     6c4:	58                   	pop    %eax
     6c5:	5a                   	pop    %edx
     6c6:	6a 00                	push   $0x0
     6c8:	57                   	push   %edi
     6c9:	e8 45 06 00 00       	call   d13 <open>
     6ce:	83 c4 10             	add    $0x10,%esp
     6d1:	8b 55 84             	mov    -0x7c(%ebp),%edx
     6d4:	85 c0                	test   %eax,%eax
     6d6:	0f 88 51 02 00 00    	js     92d <run_command+0x4ad>
    if (output_file) {
     6dc:	85 d2                	test   %edx,%edx
     6de:	89 55 84             	mov    %edx,-0x7c(%ebp)
     6e1:	0f 84 33 01 00 00    	je     81a <run_command+0x39a>
        stdout_copy = dup(1);
     6e7:	83 ec 0c             	sub    $0xc,%esp
     6ea:	6a 01                	push   $0x1
     6ec:	e8 5a 06 00 00       	call   d4b <dup>
        close(1);
     6f1:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
        stdout_copy = dup(1);
     6f8:	89 c7                	mov    %eax,%edi
        close(1);
     6fa:	e8 fc 05 00 00       	call   cfb <close>
        if (open(output_file, O_WRONLY | O_CREATE | O_TRUNC) < 0) {
     6ff:	8b 55 84             	mov    -0x7c(%ebp),%edx
     702:	59                   	pop    %ecx
     703:	58                   	pop    %eax
     704:	68 01 06 00 00       	push   $0x601
     709:	52                   	push   %edx
     70a:	e8 04 06 00 00       	call   d13 <open>
     70f:	83 c4 10             	add    $0x10,%esp
     712:	8b 55 84             	mov    -0x7c(%ebp),%edx
     715:	85 c0                	test   %eax,%eax
     717:	0f 88 33 02 00 00    	js     950 <run_command+0x4d0>
    int stdin_copy = -1, stdout_copy = -1;
     71d:	31 c0                	xor    %eax,%eax
     71f:	b9 65 00 00 00       	mov    $0x65,%ecx
     724:	eb 11                	jmp    737 <run_command+0x2b7>
     726:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     72d:	8d 76 00             	lea    0x0(%esi),%esi
    while (n && *s1 && (*s1 == *s2)) {
     730:	0f b6 88 c6 11 00 00 	movzbl 0x11c6(%eax),%ecx
     737:	0f b6 14 06          	movzbl (%esi,%eax,1),%edx
     73b:	84 d2                	test   %dl,%dl
     73d:	0f 84 e1 00 00 00    	je     824 <run_command+0x3a4>
     743:	38 ca                	cmp    %cl,%dl
     745:	0f 85 e1 00 00 00    	jne    82c <run_command+0x3ac>
     74b:	83 c0 01             	add    $0x1,%eax
     74e:	83 f8 05             	cmp    $0x5,%eax
     751:	75 dd                	jne    730 <run_command+0x2b0>
        echo(command);
     753:	83 ec 0c             	sub    $0xc,%esp
     756:	56                   	push   %esi
     757:	e8 04 fc ff ff       	call   360 <echo>
     75c:	83 c4 10             	add    $0x10,%esp
    if (stdin_copy != -1) {
     75f:	83 fb ff             	cmp    $0xffffffff,%ebx
     762:	74 1d                	je     781 <run_command+0x301>
        close(0);
     764:	83 ec 0c             	sub    $0xc,%esp
     767:	6a 00                	push   $0x0
     769:	e8 8d 05 00 00       	call   cfb <close>
        dup(stdin_copy);
     76e:	89 1c 24             	mov    %ebx,(%esp)
     771:	e8 d5 05 00 00       	call   d4b <dup>
        close(stdin_copy);
     776:	89 1c 24             	mov    %ebx,(%esp)
     779:	e8 7d 05 00 00       	call   cfb <close>
     77e:	83 c4 10             	add    $0x10,%esp
    if (stdout_copy != -1) {
     781:	83 ff ff             	cmp    $0xffffffff,%edi
     784:	0f 84 2f fe ff ff    	je     5b9 <run_command+0x139>
        close(1);
     78a:	83 ec 0c             	sub    $0xc,%esp
     78d:	6a 01                	push   $0x1
     78f:	e8 67 05 00 00       	call   cfb <close>
        dup(stdout_copy);
     794:	89 3c 24             	mov    %edi,(%esp)
     797:	e8 af 05 00 00       	call   d4b <dup>
        close(stdout_copy);
     79c:	89 7d 08             	mov    %edi,0x8(%ebp)
     79f:	83 c4 10             	add    $0x10,%esp
}
     7a2:	8d 65 f4             	lea    -0xc(%ebp),%esp
     7a5:	5b                   	pop    %ebx
     7a6:	5e                   	pop    %esi
     7a7:	5f                   	pop    %edi
     7a8:	5d                   	pop    %ebp
        close(stdout_copy);
     7a9:	e9 4d 05 00 00       	jmp    cfb <close>
     7ae:	66 90                	xchg   %ax,%ax
    return 0;
     7b0:	31 c9                	xor    %ecx,%ecx
        while (*input_file == ' ') input_file++;
     7b2:	0f b6 42 01          	movzbl 0x1(%edx),%eax
        *input_redirect = '\0';
     7b6:	c6 02 00             	movb   $0x0,(%edx)
        input_file = input_redirect + 1;
     7b9:	8d 5a 01             	lea    0x1(%edx),%ebx
        while (*input_file == ' ') input_file++;
     7bc:	3c 20                	cmp    $0x20,%al
     7be:	75 0b                	jne    7cb <run_command+0x34b>
     7c0:	0f b6 43 01          	movzbl 0x1(%ebx),%eax
     7c4:	83 c3 01             	add    $0x1,%ebx
     7c7:	3c 20                	cmp    $0x20,%al
     7c9:	74 f5                	je     7c0 <run_command+0x340>
        while (*end && *end != ' ' && *end != '>') end++;
     7cb:	a8 df                	test   $0xdf,%al
     7cd:	74 47                	je     816 <run_command+0x396>
     7cf:	3c 3e                	cmp    $0x3e,%al
     7d1:	74 43                	je     816 <run_command+0x396>
     7d3:	89 d8                	mov    %ebx,%eax
     7d5:	eb 0e                	jmp    7e5 <run_command+0x365>
     7d7:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     7de:	66 90                	xchg   %ax,%ax
     7e0:	80 fa 3e             	cmp    $0x3e,%dl
     7e3:	74 0c                	je     7f1 <run_command+0x371>
     7e5:	0f b6 50 01          	movzbl 0x1(%eax),%edx
     7e9:	83 c0 01             	add    $0x1,%eax
     7ec:	f6 c2 df             	test   $0xdf,%dl
     7ef:	75 ef                	jne    7e0 <run_command+0x360>
        *end = '\0';
     7f1:	c6 00 00             	movb   $0x0,(%eax)
    if (output_redirect && (!pipe_pos || output_redirect < pipe_pos)) {
     7f4:	85 ff                	test   %edi,%edi
     7f6:	0f 84 18 02 00 00    	je     a14 <run_command+0x594>
     7fc:	85 c9                	test   %ecx,%ecx
     7fe:	0f 94 c0             	sete   %al
     801:	39 cf                	cmp    %ecx,%edi
     803:	0f 92 c2             	setb   %dl
     806:	09 d0                	or     %edx,%eax
     808:	e9 26 fd ff ff       	jmp    533 <run_command+0xb3>
    char *input_file = 0;  
     80d:	31 ff                	xor    %edi,%edi
    char *output_file = 0;  
     80f:	31 d2                	xor    %edx,%edx
     811:	e9 7a fe ff ff       	jmp    690 <run_command+0x210>
        while (*end && *end != ' ' && *end != '>') end++;
     816:	89 d8                	mov    %ebx,%eax
     818:	eb d7                	jmp    7f1 <run_command+0x371>
    int stdin_copy = -1, stdout_copy = -1;
     81a:	bf ff ff ff ff       	mov    $0xffffffff,%edi
     81f:	e9 f9 fe ff ff       	jmp    71d <run_command+0x29d>
    if (my_strncmp(command, "echo ", 5) == 0) {
     824:	38 ca                	cmp    %cl,%dl
     826:	0f 84 27 ff ff ff    	je     753 <run_command+0x2d3>
        char *token = my_strtok(command, " ");
     82c:	83 ec 08             	sub    $0x8,%esp
     82f:	68 e6 11 00 00       	push   $0x11e6
     834:	56                   	push   %esi
        int i = 0;
     835:	31 f6                	xor    %esi,%esi
        char *token = my_strtok(command, " ");
     837:	e8 f4 f9 ff ff       	call   230 <my_strtok>
        while (token != 0 && i < MAX_ARGS - 1) {
     83c:	83 c4 10             	add    $0x10,%esp
     83f:	85 c0                	test   %eax,%eax
     841:	75 0a                	jne    84d <run_command+0x3cd>
     843:	eb 25                	jmp    86a <run_command+0x3ea>
     845:	8d 76 00             	lea    0x0(%esi),%esi
     848:	83 fe 08             	cmp    $0x8,%esi
     84b:	7f 1d                	jg     86a <run_command+0x3ea>
            token = my_strtok(0, " ");
     84d:	83 ec 08             	sub    $0x8,%esp
            args[i++] = token;
     850:	83 c6 01             	add    $0x1,%esi
            token = my_strtok(0, " ");
     853:	68 e6 11 00 00       	push   $0x11e6
     858:	6a 00                	push   $0x0
            args[i++] = token;
     85a:	89 44 b5 88          	mov    %eax,-0x78(%ebp,%esi,4)
            token = my_strtok(0, " ");
     85e:	e8 cd f9 ff ff       	call   230 <my_strtok>
        while (token != 0 && i < MAX_ARGS - 1) {
     863:	83 c4 10             	add    $0x10,%esp
     866:	85 c0                	test   %eax,%eax
     868:	75 de                	jne    848 <run_command+0x3c8>
        args[i] = 0;
     86a:	c7 44 b5 8c 00 00 00 	movl   $0x0,-0x74(%ebp,%esi,4)
     871:	00 
    char* ptr = dest + strlen(dest);
     872:	83 ec 0c             	sub    $0xc,%esp
     875:	8d 75 b4             	lea    -0x4c(%ebp),%esi
        char fullpath[50] = "";
     878:	31 d2                	xor    %edx,%edx
    char* ptr = dest + strlen(dest);
     87a:	56                   	push   %esi
        char fullpath[50] = "";
     87b:	66 89 55 e4          	mov    %dx,-0x1c(%ebp)
        my_strcat(fullpath, args[0]);
     87f:	8b 55 8c             	mov    -0x74(%ebp),%edx
        char fullpath[50] = "";
     882:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
        my_strcat(fullpath, args[0]);
     889:	89 55 84             	mov    %edx,-0x7c(%ebp)
        char fullpath[50] = "";
     88c:	c7 45 b8 00 00 00 00 	movl   $0x0,-0x48(%ebp)
     893:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%ebp)
     89a:	c7 45 c0 00 00 00 00 	movl   $0x0,-0x40(%ebp)
     8a1:	c7 45 c4 00 00 00 00 	movl   $0x0,-0x3c(%ebp)
     8a8:	c7 45 c8 00 00 00 00 	movl   $0x0,-0x38(%ebp)
     8af:	c7 45 cc 00 00 00 00 	movl   $0x0,-0x34(%ebp)
     8b6:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
     8bd:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
     8c4:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
     8cb:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
     8d2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
    char* ptr = dest + strlen(dest);
     8d9:	e8 22 02 00 00       	call   b00 <strlen>
    while (*src != '\0') {
     8de:	8b 55 84             	mov    -0x7c(%ebp),%edx
     8e1:	83 c4 10             	add    $0x10,%esp
    char* ptr = dest + strlen(dest);
     8e4:	01 f0                	add    %esi,%eax
    while (*src != '\0') {
     8e6:	0f b6 0a             	movzbl (%edx),%ecx
     8e9:	84 c9                	test   %cl,%cl
     8eb:	74 0f                	je     8fc <run_command+0x47c>
        *ptr++ = *src++;
     8ed:	83 c2 01             	add    $0x1,%edx
     8f0:	88 08                	mov    %cl,(%eax)
     8f2:	83 c0 01             	add    $0x1,%eax
    while (*src != '\0') {
     8f5:	0f b6 0a             	movzbl (%edx),%ecx
     8f8:	84 c9                	test   %cl,%cl
     8fa:	75 f1                	jne    8ed <run_command+0x46d>
    *ptr = '\0';
     8fc:	c6 00 00             	movb   $0x0,(%eax)
        if (fork() == 0) {
     8ff:	e8 c7 03 00 00       	call   ccb <fork>
     904:	85 c0                	test   %eax,%eax
     906:	0f 84 dc 00 00 00    	je     9e8 <run_command+0x568>
            wait();
     90c:	e8 ca 03 00 00       	call   cdb <wait>
     911:	e9 49 fe ff ff       	jmp    75f <run_command+0x2df>
            printf(1, "Error creating pipe\n");
     916:	83 ec 08             	sub    $0x8,%esp
     919:	68 b1 11 00 00       	push   $0x11b1
     91e:	6a 01                	push   $0x1
     920:	e8 0b 05 00 00       	call   e30 <printf>
            return;
     925:	83 c4 10             	add    $0x10,%esp
     928:	e9 8c fc ff ff       	jmp    5b9 <run_command+0x139>
            printf(1, "Could not open %s :(\n", input_file);
     92d:	83 ec 04             	sub    $0x4,%esp
     930:	57                   	push   %edi
     931:	68 98 11 00 00       	push   $0x1198
     936:	6a 01                	push   $0x1
     938:	e8 f3 04 00 00       	call   e30 <printf>
            dup(stdin_copy);
     93d:	89 1c 24             	mov    %ebx,(%esp)
     940:	e8 06 04 00 00       	call   d4b <dup>
            close(stdin_copy);
     945:	89 5d 08             	mov    %ebx,0x8(%ebp)
     948:	83 c4 10             	add    $0x10,%esp
     94b:	e9 52 fe ff ff       	jmp    7a2 <run_command+0x322>
            printf(1, "Could not open %s :(\n", output_file);
     950:	83 ec 04             	sub    $0x4,%esp
     953:	52                   	push   %edx
     954:	68 98 11 00 00       	push   $0x1198
     959:	6a 01                	push   $0x1
     95b:	e8 d0 04 00 00       	call   e30 <printf>
            if (stdin_copy != -1) {
     960:	83 c4 10             	add    $0x10,%esp
     963:	83 fb ff             	cmp    $0xffffffff,%ebx
     966:	74 14                	je     97c <run_command+0x4fc>
                dup(stdin_copy);
     968:	83 ec 0c             	sub    $0xc,%esp
     96b:	53                   	push   %ebx
     96c:	e8 da 03 00 00       	call   d4b <dup>
                close(stdin_copy);
     971:	89 1c 24             	mov    %ebx,(%esp)
     974:	e8 82 03 00 00       	call   cfb <close>
     979:	83 c4 10             	add    $0x10,%esp
            dup(stdout_copy);
     97c:	83 ec 0c             	sub    $0xc,%esp
     97f:	57                   	push   %edi
     980:	e9 12 fe ff ff       	jmp    797 <run_command+0x317>
    char *input_file = 0;  
     985:	31 db                	xor    %ebx,%ebx
     987:	e9 b1 fb ff ff       	jmp    53d <run_command+0xbd>
    if (output_redirect && (!pipe_pos || output_redirect < pipe_pos)) {
     98c:	85 ff                	test   %edi,%edi
     98e:	74 79                	je     a09 <run_command+0x589>
    char *input_file = 0;  
     990:	31 db                	xor    %ebx,%ebx
     992:	e9 65 fe ff ff       	jmp    7fc <run_command+0x37c>
            close(1);
     997:	83 ec 0c             	sub    $0xc,%esp
     99a:	6a 01                	push   $0x1
     99c:	e8 5a 03 00 00       	call   cfb <close>
            dup(p[1]);
     9a1:	59                   	pop    %ecx
     9a2:	ff 75 b8             	pushl  -0x48(%ebp)
     9a5:	e8 a1 03 00 00       	call   d4b <dup>
            close(p[0]);
     9aa:	5f                   	pop    %edi
     9ab:	ff 75 b4             	pushl  -0x4c(%ebp)
     9ae:	e8 48 03 00 00       	call   cfb <close>
            close(p[1]);
     9b3:	58                   	pop    %eax
     9b4:	ff 75 b8             	pushl  -0x48(%ebp)
     9b7:	e8 3f 03 00 00       	call   cfb <close>
            if (input_file) {
     9bc:	83 c4 10             	add    $0x10,%esp
     9bf:	85 db                	test   %ebx,%ebx
     9c1:	74 17                	je     9da <run_command+0x55a>
                close(0);
     9c3:	83 ec 0c             	sub    $0xc,%esp
     9c6:	6a 00                	push   $0x0
     9c8:	e8 2e 03 00 00       	call   cfb <close>
                open(input_file, O_RDONLY);
     9cd:	58                   	pop    %eax
     9ce:	5a                   	pop    %edx
     9cf:	6a 00                	push   $0x0
     9d1:	53                   	push   %ebx
     9d2:	e8 3c 03 00 00       	call   d13 <open>
     9d7:	83 c4 10             	add    $0x10,%esp
            run_command(command);
     9da:	83 ec 0c             	sub    $0xc,%esp
     9dd:	56                   	push   %esi
     9de:	e8 9d fa ff ff       	call   480 <run_command>
            exit();
     9e3:	e8 eb 02 00 00       	call   cd3 <exit>
            exec(fullpath, args);
     9e8:	50                   	push   %eax
     9e9:	50                   	push   %eax
     9ea:	8d 45 8c             	lea    -0x74(%ebp),%eax
     9ed:	50                   	push   %eax
     9ee:	56                   	push   %esi
     9ef:	e8 17 03 00 00       	call   d0b <exec>
            printf(1, "exec of %s failed\n", fullpath);
     9f4:	83 c4 0c             	add    $0xc,%esp
     9f7:	56                   	push   %esi
     9f8:	68 cc 11 00 00       	push   $0x11cc
     9fd:	6a 01                	push   $0x1
     9ff:	e8 2c 04 00 00       	call   e30 <printf>
            exit();
     a04:	e8 ca 02 00 00       	call   cd3 <exit>
    char *output_file = 0;  
     a09:	31 d2                	xor    %edx,%edx
     a0b:	89 fb                	mov    %edi,%ebx
     a0d:	89 d7                	mov    %edx,%edi
     a0f:	e9 29 fb ff ff       	jmp    53d <run_command+0xbd>
     a14:	31 d2                	xor    %edx,%edx
     a16:	89 df                	mov    %ebx,%edi
     a18:	e9 68 fc ff ff       	jmp    685 <run_command+0x205>
            close(0);
     a1d:	83 ec 0c             	sub    $0xc,%esp
     a20:	6a 00                	push   $0x0
     a22:	e8 d4 02 00 00       	call   cfb <close>
            dup(p[0]);
     a27:	58                   	pop    %eax
     a28:	ff 75 b4             	pushl  -0x4c(%ebp)
     a2b:	e8 1b 03 00 00       	call   d4b <dup>
            close(p[0]);
     a30:	58                   	pop    %eax
     a31:	ff 75 b4             	pushl  -0x4c(%ebp)
     a34:	e8 c2 02 00 00       	call   cfb <close>
            close(p[1]);
     a39:	58                   	pop    %eax
     a3a:	ff 75 b8             	pushl  -0x48(%ebp)
     a3d:	e8 b9 02 00 00       	call   cfb <close>
            if (output_file) {
     a42:	83 c4 10             	add    $0x10,%esp
     a45:	85 ff                	test   %edi,%edi
     a47:	8b 55 84             	mov    -0x7c(%ebp),%edx
     a4a:	74 1d                	je     a69 <run_command+0x5e9>
                close(1);
     a4c:	83 ec 0c             	sub    $0xc,%esp
     a4f:	6a 01                	push   $0x1
     a51:	e8 a5 02 00 00       	call   cfb <close>
                open(output_file, O_WRONLY | O_CREATE | O_TRUNC);
     a56:	5b                   	pop    %ebx
     a57:	5e                   	pop    %esi
     a58:	68 01 06 00 00       	push   $0x601
     a5d:	57                   	push   %edi
     a5e:	e8 b0 02 00 00       	call   d13 <open>
     a63:	8b 55 84             	mov    -0x7c(%ebp),%edx
     a66:	83 c4 10             	add    $0x10,%esp
            run_command(second_command);
     a69:	83 ec 0c             	sub    $0xc,%esp
     a6c:	52                   	push   %edx
     a6d:	e8 0e fa ff ff       	call   480 <run_command>
            exit();
     a72:	e8 5c 02 00 00       	call   cd3 <exit>
     a77:	66 90                	xchg   %ax,%ax
     a79:	66 90                	xchg   %ax,%ax
     a7b:	66 90                	xchg   %ax,%ax
     a7d:	66 90                	xchg   %ax,%ax
     a7f:	90                   	nop

00000a80 <strcpy>:
#include "user.h"
#include "x86.h"

char*
strcpy(char *s, const char *t)
{
     a80:	55                   	push   %ebp
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
     a81:	31 c0                	xor    %eax,%eax
{
     a83:	89 e5                	mov    %esp,%ebp
     a85:	53                   	push   %ebx
     a86:	8b 4d 08             	mov    0x8(%ebp),%ecx
     a89:	8b 5d 0c             	mov    0xc(%ebp),%ebx
     a8c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  while((*s++ = *t++) != 0)
     a90:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
     a94:	88 14 01             	mov    %dl,(%ecx,%eax,1)
     a97:	83 c0 01             	add    $0x1,%eax
     a9a:	84 d2                	test   %dl,%dl
     a9c:	75 f2                	jne    a90 <strcpy+0x10>
    ;
  return os;
}
     a9e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
     aa1:	89 c8                	mov    %ecx,%eax
     aa3:	c9                   	leave  
     aa4:	c3                   	ret    
     aa5:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     aac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00000ab0 <strcmp>:

int
strcmp(const char *p, const char *q)
{
     ab0:	55                   	push   %ebp
     ab1:	89 e5                	mov    %esp,%ebp
     ab3:	53                   	push   %ebx
     ab4:	8b 4d 08             	mov    0x8(%ebp),%ecx
     ab7:	8b 55 0c             	mov    0xc(%ebp),%edx
  while(*p && *p == *q)
     aba:	0f b6 01             	movzbl (%ecx),%eax
     abd:	0f b6 1a             	movzbl (%edx),%ebx
     ac0:	84 c0                	test   %al,%al
     ac2:	75 1d                	jne    ae1 <strcmp+0x31>
     ac4:	eb 2a                	jmp    af0 <strcmp+0x40>
     ac6:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     acd:	8d 76 00             	lea    0x0(%esi),%esi
     ad0:	0f b6 41 01          	movzbl 0x1(%ecx),%eax
    p++, q++;
     ad4:	83 c1 01             	add    $0x1,%ecx
     ad7:	83 c2 01             	add    $0x1,%edx
  return (uchar)*p - (uchar)*q;
     ada:	0f b6 1a             	movzbl (%edx),%ebx
  while(*p && *p == *q)
     add:	84 c0                	test   %al,%al
     adf:	74 0f                	je     af0 <strcmp+0x40>
     ae1:	38 d8                	cmp    %bl,%al
     ae3:	74 eb                	je     ad0 <strcmp+0x20>
  return (uchar)*p - (uchar)*q;
     ae5:	29 d8                	sub    %ebx,%eax
}
     ae7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
     aea:	c9                   	leave  
     aeb:	c3                   	ret    
     aec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
     af0:	31 c0                	xor    %eax,%eax
  return (uchar)*p - (uchar)*q;
     af2:	29 d8                	sub    %ebx,%eax
}
     af4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
     af7:	c9                   	leave  
     af8:	c3                   	ret    
     af9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00000b00 <strlen>:

uint
strlen(const char *s)
{
     b00:	55                   	push   %ebp
     b01:	89 e5                	mov    %esp,%ebp
     b03:	8b 55 08             	mov    0x8(%ebp),%edx
  int n;

  for(n = 0; s[n]; n++)
     b06:	80 3a 00             	cmpb   $0x0,(%edx)
     b09:	74 15                	je     b20 <strlen+0x20>
     b0b:	31 c0                	xor    %eax,%eax
     b0d:	8d 76 00             	lea    0x0(%esi),%esi
     b10:	83 c0 01             	add    $0x1,%eax
     b13:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
     b17:	89 c1                	mov    %eax,%ecx
     b19:	75 f5                	jne    b10 <strlen+0x10>
    ;
  return n;
}
     b1b:	89 c8                	mov    %ecx,%eax
     b1d:	5d                   	pop    %ebp
     b1e:	c3                   	ret    
     b1f:	90                   	nop
  for(n = 0; s[n]; n++)
     b20:	31 c9                	xor    %ecx,%ecx
}
     b22:	5d                   	pop    %ebp
     b23:	89 c8                	mov    %ecx,%eax
     b25:	c3                   	ret    
     b26:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     b2d:	8d 76 00             	lea    0x0(%esi),%esi

00000b30 <memset>:

void*
memset(void *dst, int c, uint n)
{
     b30:	55                   	push   %ebp
     b31:	89 e5                	mov    %esp,%ebp
     b33:	57                   	push   %edi
     b34:	8b 55 08             	mov    0x8(%ebp),%edx
}

static inline void
stosb(void *addr, int data, int cnt)
{
  asm volatile("cld; rep stosb" :
     b37:	8b 4d 10             	mov    0x10(%ebp),%ecx
     b3a:	8b 45 0c             	mov    0xc(%ebp),%eax
     b3d:	89 d7                	mov    %edx,%edi
     b3f:	fc                   	cld    
     b40:	f3 aa                	rep stos %al,%es:(%edi)
  stosb(dst, c, n);
  return dst;
}
     b42:	8b 7d fc             	mov    -0x4(%ebp),%edi
     b45:	89 d0                	mov    %edx,%eax
     b47:	c9                   	leave  
     b48:	c3                   	ret    
     b49:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00000b50 <strchr>:

char*
strchr(const char *s, char c)
{
     b50:	55                   	push   %ebp
     b51:	89 e5                	mov    %esp,%ebp
     b53:	8b 45 08             	mov    0x8(%ebp),%eax
     b56:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  for(; *s; s++)
     b5a:	0f b6 10             	movzbl (%eax),%edx
     b5d:	84 d2                	test   %dl,%dl
     b5f:	75 12                	jne    b73 <strchr+0x23>
     b61:	eb 1d                	jmp    b80 <strchr+0x30>
     b63:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
     b67:	90                   	nop
     b68:	0f b6 50 01          	movzbl 0x1(%eax),%edx
     b6c:	83 c0 01             	add    $0x1,%eax
     b6f:	84 d2                	test   %dl,%dl
     b71:	74 0d                	je     b80 <strchr+0x30>
    if(*s == c)
     b73:	38 d1                	cmp    %dl,%cl
     b75:	75 f1                	jne    b68 <strchr+0x18>
      return (char*)s;
  return 0;
}
     b77:	5d                   	pop    %ebp
     b78:	c3                   	ret    
     b79:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  return 0;
     b80:	31 c0                	xor    %eax,%eax
}
     b82:	5d                   	pop    %ebp
     b83:	c3                   	ret    
     b84:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     b8b:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
     b8f:	90                   	nop

00000b90 <gets>:

char*
gets(char *buf, int max)
{
     b90:	55                   	push   %ebp
     b91:	89 e5                	mov    %esp,%ebp
     b93:	57                   	push   %edi
     b94:	56                   	push   %esi
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
     b95:	31 f6                	xor    %esi,%esi
{
     b97:	53                   	push   %ebx
     b98:	89 f3                	mov    %esi,%ebx
     b9a:	83 ec 1c             	sub    $0x1c,%esp
     b9d:	8b 7d 08             	mov    0x8(%ebp),%edi
  for(i=0; i+1 < max; ){
     ba0:	eb 2f                	jmp    bd1 <gets+0x41>
     ba2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    cc = read(0, &c, 1);
     ba8:	83 ec 04             	sub    $0x4,%esp
     bab:	8d 45 e7             	lea    -0x19(%ebp),%eax
     bae:	6a 01                	push   $0x1
     bb0:	50                   	push   %eax
     bb1:	6a 00                	push   $0x0
     bb3:	e8 33 01 00 00       	call   ceb <read>
    if(cc < 1)
     bb8:	83 c4 10             	add    $0x10,%esp
     bbb:	85 c0                	test   %eax,%eax
     bbd:	7e 1c                	jle    bdb <gets+0x4b>
      break;
    buf[i++] = c;
     bbf:	0f b6 45 e7          	movzbl -0x19(%ebp),%eax
    if(c == '\n' || c == '\r')
     bc3:	83 c7 01             	add    $0x1,%edi
    buf[i++] = c;
     bc6:	88 47 ff             	mov    %al,-0x1(%edi)
    if(c == '\n' || c == '\r')
     bc9:	3c 0a                	cmp    $0xa,%al
     bcb:	74 23                	je     bf0 <gets+0x60>
     bcd:	3c 0d                	cmp    $0xd,%al
     bcf:	74 1f                	je     bf0 <gets+0x60>
  for(i=0; i+1 < max; ){
     bd1:	83 c3 01             	add    $0x1,%ebx
    buf[i++] = c;
     bd4:	89 fe                	mov    %edi,%esi
  for(i=0; i+1 < max; ){
     bd6:	3b 5d 0c             	cmp    0xc(%ebp),%ebx
     bd9:	7c cd                	jl     ba8 <gets+0x18>
     bdb:	89 f3                	mov    %esi,%ebx
      break;
  }
  buf[i] = '\0';
  return buf;
}
     bdd:	8b 45 08             	mov    0x8(%ebp),%eax
  buf[i] = '\0';
     be0:	c6 03 00             	movb   $0x0,(%ebx)
}
     be3:	8d 65 f4             	lea    -0xc(%ebp),%esp
     be6:	5b                   	pop    %ebx
     be7:	5e                   	pop    %esi
     be8:	5f                   	pop    %edi
     be9:	5d                   	pop    %ebp
     bea:	c3                   	ret    
     beb:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
     bef:	90                   	nop
  buf[i] = '\0';
     bf0:	8b 75 08             	mov    0x8(%ebp),%esi
}
     bf3:	8b 45 08             	mov    0x8(%ebp),%eax
  buf[i] = '\0';
     bf6:	01 de                	add    %ebx,%esi
     bf8:	89 f3                	mov    %esi,%ebx
     bfa:	c6 03 00             	movb   $0x0,(%ebx)
}
     bfd:	8d 65 f4             	lea    -0xc(%ebp),%esp
     c00:	5b                   	pop    %ebx
     c01:	5e                   	pop    %esi
     c02:	5f                   	pop    %edi
     c03:	5d                   	pop    %ebp
     c04:	c3                   	ret    
     c05:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     c0c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00000c10 <stat>:

int
stat(const char *n, struct stat *st)
{
     c10:	55                   	push   %ebp
     c11:	89 e5                	mov    %esp,%ebp
     c13:	56                   	push   %esi
     c14:	53                   	push   %ebx
  int fd;
  int r;

  fd = open(n, O_RDONLY);
     c15:	83 ec 08             	sub    $0x8,%esp
     c18:	6a 00                	push   $0x0
     c1a:	ff 75 08             	pushl  0x8(%ebp)
     c1d:	e8 f1 00 00 00       	call   d13 <open>
  if(fd < 0)
     c22:	83 c4 10             	add    $0x10,%esp
     c25:	85 c0                	test   %eax,%eax
     c27:	78 27                	js     c50 <stat+0x40>
    return -1;
  r = fstat(fd, st);
     c29:	83 ec 08             	sub    $0x8,%esp
     c2c:	ff 75 0c             	pushl  0xc(%ebp)
     c2f:	89 c3                	mov    %eax,%ebx
     c31:	50                   	push   %eax
     c32:	e8 f4 00 00 00       	call   d2b <fstat>
  close(fd);
     c37:	89 1c 24             	mov    %ebx,(%esp)
  r = fstat(fd, st);
     c3a:	89 c6                	mov    %eax,%esi
  close(fd);
     c3c:	e8 ba 00 00 00       	call   cfb <close>
  return r;
     c41:	83 c4 10             	add    $0x10,%esp
}
     c44:	8d 65 f8             	lea    -0x8(%ebp),%esp
     c47:	89 f0                	mov    %esi,%eax
     c49:	5b                   	pop    %ebx
     c4a:	5e                   	pop    %esi
     c4b:	5d                   	pop    %ebp
     c4c:	c3                   	ret    
     c4d:	8d 76 00             	lea    0x0(%esi),%esi
    return -1;
     c50:	be ff ff ff ff       	mov    $0xffffffff,%esi
     c55:	eb ed                	jmp    c44 <stat+0x34>
     c57:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     c5e:	66 90                	xchg   %ax,%ax

00000c60 <atoi>:

int
atoi(const char *s)
{
     c60:	55                   	push   %ebp
     c61:	89 e5                	mov    %esp,%ebp
     c63:	53                   	push   %ebx
     c64:	8b 55 08             	mov    0x8(%ebp),%edx
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
     c67:	0f be 02             	movsbl (%edx),%eax
     c6a:	8d 48 d0             	lea    -0x30(%eax),%ecx
     c6d:	80 f9 09             	cmp    $0x9,%cl
  n = 0;
     c70:	b9 00 00 00 00       	mov    $0x0,%ecx
  while('0' <= *s && *s <= '9')
     c75:	77 1e                	ja     c95 <atoi+0x35>
     c77:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     c7e:	66 90                	xchg   %ax,%ax
    n = n*10 + *s++ - '0';
     c80:	83 c2 01             	add    $0x1,%edx
     c83:	8d 0c 89             	lea    (%ecx,%ecx,4),%ecx
     c86:	8d 4c 48 d0          	lea    -0x30(%eax,%ecx,2),%ecx
  while('0' <= *s && *s <= '9')
     c8a:	0f be 02             	movsbl (%edx),%eax
     c8d:	8d 58 d0             	lea    -0x30(%eax),%ebx
     c90:	80 fb 09             	cmp    $0x9,%bl
     c93:	76 eb                	jbe    c80 <atoi+0x20>
  return n;
}
     c95:	8b 5d fc             	mov    -0x4(%ebp),%ebx
     c98:	89 c8                	mov    %ecx,%eax
     c9a:	c9                   	leave  
     c9b:	c3                   	ret    
     c9c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00000ca0 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
     ca0:	55                   	push   %ebp
     ca1:	89 e5                	mov    %esp,%ebp
     ca3:	57                   	push   %edi
     ca4:	8b 45 10             	mov    0x10(%ebp),%eax
     ca7:	8b 55 08             	mov    0x8(%ebp),%edx
     caa:	56                   	push   %esi
     cab:	8b 75 0c             	mov    0xc(%ebp),%esi
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  while(n-- > 0)
     cae:	85 c0                	test   %eax,%eax
     cb0:	7e 13                	jle    cc5 <memmove+0x25>
     cb2:	01 d0                	add    %edx,%eax
  dst = vdst;
     cb4:	89 d7                	mov    %edx,%edi
     cb6:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     cbd:	8d 76 00             	lea    0x0(%esi),%esi
    *dst++ = *src++;
     cc0:	a4                   	movsb  %ds:(%esi),%es:(%edi)
  while(n-- > 0)
     cc1:	39 f8                	cmp    %edi,%eax
     cc3:	75 fb                	jne    cc0 <memmove+0x20>
  return vdst;
}
     cc5:	5e                   	pop    %esi
     cc6:	89 d0                	mov    %edx,%eax
     cc8:	5f                   	pop    %edi
     cc9:	5d                   	pop    %ebp
     cca:	c3                   	ret    

00000ccb <fork>:
  name: \
    movl $SYS_ ## name, %eax; \
    int $T_SYSCALL; \
    ret

SYSCALL(fork)
     ccb:	b8 01 00 00 00       	mov    $0x1,%eax
     cd0:	cd 40                	int    $0x40
     cd2:	c3                   	ret    

00000cd3 <exit>:
SYSCALL(exit)
     cd3:	b8 02 00 00 00       	mov    $0x2,%eax
     cd8:	cd 40                	int    $0x40
     cda:	c3                   	ret    

00000cdb <wait>:
SYSCALL(wait)
     cdb:	b8 03 00 00 00       	mov    $0x3,%eax
     ce0:	cd 40                	int    $0x40
     ce2:	c3                   	ret    

00000ce3 <pipe>:
SYSCALL(pipe)
     ce3:	b8 04 00 00 00       	mov    $0x4,%eax
     ce8:	cd 40                	int    $0x40
     cea:	c3                   	ret    

00000ceb <read>:
SYSCALL(read)
     ceb:	b8 05 00 00 00       	mov    $0x5,%eax
     cf0:	cd 40                	int    $0x40
     cf2:	c3                   	ret    

00000cf3 <write>:
SYSCALL(write)
     cf3:	b8 10 00 00 00       	mov    $0x10,%eax
     cf8:	cd 40                	int    $0x40
     cfa:	c3                   	ret    

00000cfb <close>:
SYSCALL(close)
     cfb:	b8 15 00 00 00       	mov    $0x15,%eax
     d00:	cd 40                	int    $0x40
     d02:	c3                   	ret    

00000d03 <kill>:
SYSCALL(kill)
     d03:	b8 06 00 00 00       	mov    $0x6,%eax
     d08:	cd 40                	int    $0x40
     d0a:	c3                   	ret    

00000d0b <exec>:
SYSCALL(exec)
     d0b:	b8 07 00 00 00       	mov    $0x7,%eax
     d10:	cd 40                	int    $0x40
     d12:	c3                   	ret    

00000d13 <open>:
SYSCALL(open)
     d13:	b8 0f 00 00 00       	mov    $0xf,%eax
     d18:	cd 40                	int    $0x40
     d1a:	c3                   	ret    

00000d1b <mknod>:
SYSCALL(mknod)
     d1b:	b8 11 00 00 00       	mov    $0x11,%eax
     d20:	cd 40                	int    $0x40
     d22:	c3                   	ret    

00000d23 <unlink>:
SYSCALL(unlink)
     d23:	b8 12 00 00 00       	mov    $0x12,%eax
     d28:	cd 40                	int    $0x40
     d2a:	c3                   	ret    

00000d2b <fstat>:
SYSCALL(fstat)
     d2b:	b8 08 00 00 00       	mov    $0x8,%eax
     d30:	cd 40                	int    $0x40
     d32:	c3                   	ret    

00000d33 <link>:
SYSCALL(link)
     d33:	b8 13 00 00 00       	mov    $0x13,%eax
     d38:	cd 40                	int    $0x40
     d3a:	c3                   	ret    

00000d3b <mkdir>:
SYSCALL(mkdir)
     d3b:	b8 14 00 00 00       	mov    $0x14,%eax
     d40:	cd 40                	int    $0x40
     d42:	c3                   	ret    

00000d43 <chdir>:
SYSCALL(chdir)
     d43:	b8 09 00 00 00       	mov    $0x9,%eax
     d48:	cd 40                	int    $0x40
     d4a:	c3                   	ret    

00000d4b <dup>:
SYSCALL(dup)
     d4b:	b8 0a 00 00 00       	mov    $0xa,%eax
     d50:	cd 40                	int    $0x40
     d52:	c3                   	ret    

00000d53 <getpid>:
SYSCALL(getpid)
     d53:	b8 0b 00 00 00       	mov    $0xb,%eax
     d58:	cd 40                	int    $0x40
     d5a:	c3                   	ret    

00000d5b <sbrk>:
SYSCALL(sbrk)
     d5b:	b8 0c 00 00 00       	mov    $0xc,%eax
     d60:	cd 40                	int    $0x40
     d62:	c3                   	ret    

00000d63 <sleep>:
SYSCALL(sleep)
     d63:	b8 0d 00 00 00       	mov    $0xd,%eax
     d68:	cd 40                	int    $0x40
     d6a:	c3                   	ret    

00000d6b <uptime>:
SYSCALL(uptime)
     d6b:	b8 0e 00 00 00       	mov    $0xe,%eax
     d70:	cd 40                	int    $0x40
     d72:	c3                   	ret    

00000d73 <getreadcount>:
     d73:	b8 16 00 00 00       	mov    $0x16,%eax
     d78:	cd 40                	int    $0x40
     d7a:	c3                   	ret    
     d7b:	66 90                	xchg   %ax,%ax
     d7d:	66 90                	xchg   %ax,%ax
     d7f:	90                   	nop

00000d80 <printint>:
  write(fd, &c, 1);
}

static void
printint(int fd, int xx, int base, int sgn)
{
     d80:	55                   	push   %ebp
     d81:	89 e5                	mov    %esp,%ebp
     d83:	57                   	push   %edi
     d84:	56                   	push   %esi
     d85:	53                   	push   %ebx
     d86:	83 ec 3c             	sub    $0x3c,%esp
     d89:	89 4d c4             	mov    %ecx,-0x3c(%ebp)
  uint x;

  neg = 0;
  if(sgn && xx < 0){
    neg = 1;
    x = -xx;
     d8c:	89 d1                	mov    %edx,%ecx
{
     d8e:	89 45 b8             	mov    %eax,-0x48(%ebp)
  if(sgn && xx < 0){
     d91:	85 d2                	test   %edx,%edx
     d93:	0f 89 7f 00 00 00    	jns    e18 <printint+0x98>
     d99:	f6 45 08 01          	testb  $0x1,0x8(%ebp)
     d9d:	74 79                	je     e18 <printint+0x98>
    neg = 1;
     d9f:	c7 45 bc 01 00 00 00 	movl   $0x1,-0x44(%ebp)
    x = -xx;
     da6:	f7 d9                	neg    %ecx
  } else {
    x = xx;
  }

  i = 0;
     da8:	31 db                	xor    %ebx,%ebx
     daa:	8d 75 d7             	lea    -0x29(%ebp),%esi
     dad:	8d 76 00             	lea    0x0(%esi),%esi
  do{
    buf[i++] = digits[x % base];
     db0:	89 c8                	mov    %ecx,%eax
     db2:	31 d2                	xor    %edx,%edx
     db4:	89 cf                	mov    %ecx,%edi
     db6:	f7 75 c4             	divl   -0x3c(%ebp)
     db9:	0f b6 92 f0 11 00 00 	movzbl 0x11f0(%edx),%edx
     dc0:	89 45 c0             	mov    %eax,-0x40(%ebp)
     dc3:	89 d8                	mov    %ebx,%eax
     dc5:	8d 5b 01             	lea    0x1(%ebx),%ebx
  }while((x /= base) != 0);
     dc8:	8b 4d c0             	mov    -0x40(%ebp),%ecx
    buf[i++] = digits[x % base];
     dcb:	88 14 1e             	mov    %dl,(%esi,%ebx,1)
  }while((x /= base) != 0);
     dce:	39 7d c4             	cmp    %edi,-0x3c(%ebp)
     dd1:	76 dd                	jbe    db0 <printint+0x30>
  if(neg)
     dd3:	8b 4d bc             	mov    -0x44(%ebp),%ecx
     dd6:	85 c9                	test   %ecx,%ecx
     dd8:	74 0c                	je     de6 <printint+0x66>
    buf[i++] = '-';
     dda:	c6 44 1d d8 2d       	movb   $0x2d,-0x28(%ebp,%ebx,1)
    buf[i++] = digits[x % base];
     ddf:	89 d8                	mov    %ebx,%eax
    buf[i++] = '-';
     de1:	ba 2d 00 00 00       	mov    $0x2d,%edx

  while(--i >= 0)
     de6:	8b 7d b8             	mov    -0x48(%ebp),%edi
     de9:	8d 5c 05 d7          	lea    -0x29(%ebp,%eax,1),%ebx
     ded:	eb 07                	jmp    df6 <printint+0x76>
     def:	90                   	nop
    putc(fd, buf[i]);
     df0:	0f b6 13             	movzbl (%ebx),%edx
     df3:	83 eb 01             	sub    $0x1,%ebx
  write(fd, &c, 1);
     df6:	83 ec 04             	sub    $0x4,%esp
     df9:	88 55 d7             	mov    %dl,-0x29(%ebp)
     dfc:	6a 01                	push   $0x1
     dfe:	56                   	push   %esi
     dff:	57                   	push   %edi
     e00:	e8 ee fe ff ff       	call   cf3 <write>
  while(--i >= 0)
     e05:	83 c4 10             	add    $0x10,%esp
     e08:	39 de                	cmp    %ebx,%esi
     e0a:	75 e4                	jne    df0 <printint+0x70>
}
     e0c:	8d 65 f4             	lea    -0xc(%ebp),%esp
     e0f:	5b                   	pop    %ebx
     e10:	5e                   	pop    %esi
     e11:	5f                   	pop    %edi
     e12:	5d                   	pop    %ebp
     e13:	c3                   	ret    
     e14:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  neg = 0;
     e18:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%ebp)
     e1f:	eb 87                	jmp    da8 <printint+0x28>
     e21:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     e28:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     e2f:	90                   	nop

00000e30 <printf>:

// Print to the given fd. Only understands %d, %x, %p, %s.
void
printf(int fd, const char *fmt, ...)
{
     e30:	55                   	push   %ebp
     e31:	89 e5                	mov    %esp,%ebp
     e33:	57                   	push   %edi
     e34:	56                   	push   %esi
     e35:	53                   	push   %ebx
     e36:	83 ec 2c             	sub    $0x2c,%esp
  int c, i, state;
  uint *ap;

  state = 0;
  ap = (uint*)(void*)&fmt + 1;
  for(i = 0; fmt[i]; i++){
     e39:	8b 75 0c             	mov    0xc(%ebp),%esi
     e3c:	0f b6 1e             	movzbl (%esi),%ebx
     e3f:	84 db                	test   %bl,%bl
     e41:	0f 84 b8 00 00 00    	je     eff <printf+0xcf>
  ap = (uint*)(void*)&fmt + 1;
     e47:	8d 45 10             	lea    0x10(%ebp),%eax
     e4a:	83 c6 01             	add    $0x1,%esi
  write(fd, &c, 1);
     e4d:	8d 7d e7             	lea    -0x19(%ebp),%edi
  state = 0;
     e50:	31 d2                	xor    %edx,%edx
  ap = (uint*)(void*)&fmt + 1;
     e52:	89 45 d0             	mov    %eax,-0x30(%ebp)
     e55:	eb 37                	jmp    e8e <printf+0x5e>
     e57:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     e5e:	66 90                	xchg   %ax,%ax
     e60:	89 55 d4             	mov    %edx,-0x2c(%ebp)
    c = fmt[i] & 0xff;
    if(state == 0){
      if(c == '%'){
        state = '%';
     e63:	ba 25 00 00 00       	mov    $0x25,%edx
      if(c == '%'){
     e68:	83 f8 25             	cmp    $0x25,%eax
     e6b:	74 17                	je     e84 <printf+0x54>
  write(fd, &c, 1);
     e6d:	83 ec 04             	sub    $0x4,%esp
     e70:	88 5d e7             	mov    %bl,-0x19(%ebp)
     e73:	6a 01                	push   $0x1
     e75:	57                   	push   %edi
     e76:	ff 75 08             	pushl  0x8(%ebp)
     e79:	e8 75 fe ff ff       	call   cf3 <write>
     e7e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
      } else {
        putc(fd, c);
     e81:	83 c4 10             	add    $0x10,%esp
  for(i = 0; fmt[i]; i++){
     e84:	0f b6 1e             	movzbl (%esi),%ebx
     e87:	83 c6 01             	add    $0x1,%esi
     e8a:	84 db                	test   %bl,%bl
     e8c:	74 71                	je     eff <printf+0xcf>
    c = fmt[i] & 0xff;
     e8e:	0f be cb             	movsbl %bl,%ecx
     e91:	0f b6 c3             	movzbl %bl,%eax
    if(state == 0){
     e94:	85 d2                	test   %edx,%edx
     e96:	74 c8                	je     e60 <printf+0x30>
      }
    } else if(state == '%'){
     e98:	83 fa 25             	cmp    $0x25,%edx
     e9b:	75 e7                	jne    e84 <printf+0x54>
      if(c == 'd'){
     e9d:	83 f8 64             	cmp    $0x64,%eax
     ea0:	0f 84 9a 00 00 00    	je     f40 <printf+0x110>
        printint(fd, *ap, 10, 1);
        ap++;
      } else if(c == 'x' || c == 'p'){
     ea6:	81 e1 f7 00 00 00    	and    $0xf7,%ecx
     eac:	83 f9 70             	cmp    $0x70,%ecx
     eaf:	74 5f                	je     f10 <printf+0xe0>
        printint(fd, *ap, 16, 0);
        ap++;
      } else if(c == 's'){
     eb1:	83 f8 73             	cmp    $0x73,%eax
     eb4:	0f 84 d6 00 00 00    	je     f90 <printf+0x160>
          s = "(null)";
        while(*s != 0){
          putc(fd, *s);
          s++;
        }
      } else if(c == 'c'){
     eba:	83 f8 63             	cmp    $0x63,%eax
     ebd:	0f 84 8d 00 00 00    	je     f50 <printf+0x120>
        putc(fd, *ap);
        ap++;
      } else if(c == '%'){
     ec3:	83 f8 25             	cmp    $0x25,%eax
     ec6:	0f 84 b4 00 00 00    	je     f80 <printf+0x150>
  write(fd, &c, 1);
     ecc:	83 ec 04             	sub    $0x4,%esp
     ecf:	c6 45 e7 25          	movb   $0x25,-0x19(%ebp)
     ed3:	6a 01                	push   $0x1
     ed5:	57                   	push   %edi
     ed6:	ff 75 08             	pushl  0x8(%ebp)
     ed9:	e8 15 fe ff ff       	call   cf3 <write>
        putc(fd, c);
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
     ede:	88 5d e7             	mov    %bl,-0x19(%ebp)
  write(fd, &c, 1);
     ee1:	83 c4 0c             	add    $0xc,%esp
     ee4:	6a 01                	push   $0x1
  for(i = 0; fmt[i]; i++){
     ee6:	83 c6 01             	add    $0x1,%esi
  write(fd, &c, 1);
     ee9:	57                   	push   %edi
     eea:	ff 75 08             	pushl  0x8(%ebp)
     eed:	e8 01 fe ff ff       	call   cf3 <write>
  for(i = 0; fmt[i]; i++){
     ef2:	0f b6 5e ff          	movzbl -0x1(%esi),%ebx
        putc(fd, c);
     ef6:	83 c4 10             	add    $0x10,%esp
      }
      state = 0;
     ef9:	31 d2                	xor    %edx,%edx
  for(i = 0; fmt[i]; i++){
     efb:	84 db                	test   %bl,%bl
     efd:	75 8f                	jne    e8e <printf+0x5e>
    }
  }
}
     eff:	8d 65 f4             	lea    -0xc(%ebp),%esp
     f02:	5b                   	pop    %ebx
     f03:	5e                   	pop    %esi
     f04:	5f                   	pop    %edi
     f05:	5d                   	pop    %ebp
     f06:	c3                   	ret    
     f07:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     f0e:	66 90                	xchg   %ax,%ax
        printint(fd, *ap, 16, 0);
     f10:	83 ec 0c             	sub    $0xc,%esp
     f13:	b9 10 00 00 00       	mov    $0x10,%ecx
     f18:	6a 00                	push   $0x0
     f1a:	8b 5d d0             	mov    -0x30(%ebp),%ebx
     f1d:	8b 45 08             	mov    0x8(%ebp),%eax
     f20:	8b 13                	mov    (%ebx),%edx
     f22:	e8 59 fe ff ff       	call   d80 <printint>
        ap++;
     f27:	89 d8                	mov    %ebx,%eax
     f29:	83 c4 10             	add    $0x10,%esp
      state = 0;
     f2c:	31 d2                	xor    %edx,%edx
        ap++;
     f2e:	83 c0 04             	add    $0x4,%eax
     f31:	89 45 d0             	mov    %eax,-0x30(%ebp)
     f34:	e9 4b ff ff ff       	jmp    e84 <printf+0x54>
     f39:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        printint(fd, *ap, 10, 1);
     f40:	83 ec 0c             	sub    $0xc,%esp
     f43:	b9 0a 00 00 00       	mov    $0xa,%ecx
     f48:	6a 01                	push   $0x1
     f4a:	eb ce                	jmp    f1a <printf+0xea>
     f4c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        putc(fd, *ap);
     f50:	8b 5d d0             	mov    -0x30(%ebp),%ebx
  write(fd, &c, 1);
     f53:	83 ec 04             	sub    $0x4,%esp
        putc(fd, *ap);
     f56:	8b 03                	mov    (%ebx),%eax
  write(fd, &c, 1);
     f58:	6a 01                	push   $0x1
        ap++;
     f5a:	83 c3 04             	add    $0x4,%ebx
  write(fd, &c, 1);
     f5d:	57                   	push   %edi
     f5e:	ff 75 08             	pushl  0x8(%ebp)
        putc(fd, *ap);
     f61:	88 45 e7             	mov    %al,-0x19(%ebp)
  write(fd, &c, 1);
     f64:	e8 8a fd ff ff       	call   cf3 <write>
        ap++;
     f69:	89 5d d0             	mov    %ebx,-0x30(%ebp)
     f6c:	83 c4 10             	add    $0x10,%esp
      state = 0;
     f6f:	31 d2                	xor    %edx,%edx
     f71:	e9 0e ff ff ff       	jmp    e84 <printf+0x54>
     f76:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     f7d:	8d 76 00             	lea    0x0(%esi),%esi
        putc(fd, c);
     f80:	88 5d e7             	mov    %bl,-0x19(%ebp)
  write(fd, &c, 1);
     f83:	83 ec 04             	sub    $0x4,%esp
     f86:	e9 59 ff ff ff       	jmp    ee4 <printf+0xb4>
     f8b:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
     f8f:	90                   	nop
        s = (char*)*ap;
     f90:	8b 45 d0             	mov    -0x30(%ebp),%eax
     f93:	8b 18                	mov    (%eax),%ebx
        ap++;
     f95:	83 c0 04             	add    $0x4,%eax
     f98:	89 45 d0             	mov    %eax,-0x30(%ebp)
        if(s == 0)
     f9b:	85 db                	test   %ebx,%ebx
     f9d:	74 17                	je     fb6 <printf+0x186>
        while(*s != 0){
     f9f:	0f b6 03             	movzbl (%ebx),%eax
      state = 0;
     fa2:	31 d2                	xor    %edx,%edx
        while(*s != 0){
     fa4:	84 c0                	test   %al,%al
     fa6:	0f 84 d8 fe ff ff    	je     e84 <printf+0x54>
     fac:	89 75 d4             	mov    %esi,-0x2c(%ebp)
     faf:	89 de                	mov    %ebx,%esi
     fb1:	8b 5d 08             	mov    0x8(%ebp),%ebx
     fb4:	eb 1a                	jmp    fd0 <printf+0x1a0>
          s = "(null)";
     fb6:	bb e8 11 00 00       	mov    $0x11e8,%ebx
        while(*s != 0){
     fbb:	89 75 d4             	mov    %esi,-0x2c(%ebp)
     fbe:	b8 28 00 00 00       	mov    $0x28,%eax
     fc3:	89 de                	mov    %ebx,%esi
     fc5:	8b 5d 08             	mov    0x8(%ebp),%ebx
     fc8:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     fcf:	90                   	nop
  write(fd, &c, 1);
     fd0:	83 ec 04             	sub    $0x4,%esp
          s++;
     fd3:	83 c6 01             	add    $0x1,%esi
     fd6:	88 45 e7             	mov    %al,-0x19(%ebp)
  write(fd, &c, 1);
     fd9:	6a 01                	push   $0x1
     fdb:	57                   	push   %edi
     fdc:	53                   	push   %ebx
     fdd:	e8 11 fd ff ff       	call   cf3 <write>
        while(*s != 0){
     fe2:	0f b6 06             	movzbl (%esi),%eax
     fe5:	83 c4 10             	add    $0x10,%esp
     fe8:	84 c0                	test   %al,%al
     fea:	75 e4                	jne    fd0 <printf+0x1a0>
      state = 0;
     fec:	8b 75 d4             	mov    -0x2c(%ebp),%esi
     fef:	31 d2                	xor    %edx,%edx
     ff1:	e9 8e fe ff ff       	jmp    e84 <printf+0x54>
     ff6:	66 90                	xchg   %ax,%ax
     ff8:	66 90                	xchg   %ax,%ax
     ffa:	66 90                	xchg   %ax,%ax
     ffc:	66 90                	xchg   %ax,%ax
     ffe:	66 90                	xchg   %ax,%ax

00001000 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
    1000:	55                   	push   %ebp
  Header *bp, *p;

  bp = (Header*)ap - 1;
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    1001:	a1 68 16 00 00       	mov    0x1668,%eax
{
    1006:	89 e5                	mov    %esp,%ebp
    1008:	57                   	push   %edi
    1009:	56                   	push   %esi
    100a:	53                   	push   %ebx
    100b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  bp = (Header*)ap - 1;
    100e:	8d 4b f8             	lea    -0x8(%ebx),%ecx
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    1011:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    1018:	89 c2                	mov    %eax,%edx
    101a:	8b 00                	mov    (%eax),%eax
    101c:	39 ca                	cmp    %ecx,%edx
    101e:	73 30                	jae    1050 <free+0x50>
    1020:	39 c1                	cmp    %eax,%ecx
    1022:	72 04                	jb     1028 <free+0x28>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    1024:	39 c2                	cmp    %eax,%edx
    1026:	72 f0                	jb     1018 <free+0x18>
      break;
  if(bp + bp->s.size == p->s.ptr){
    1028:	8b 73 fc             	mov    -0x4(%ebx),%esi
    102b:	8d 3c f1             	lea    (%ecx,%esi,8),%edi
    102e:	39 f8                	cmp    %edi,%eax
    1030:	74 30                	je     1062 <free+0x62>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
  } else
    bp->s.ptr = p->s.ptr;
    1032:	89 43 f8             	mov    %eax,-0x8(%ebx)
  if(p + p->s.size == bp){
    1035:	8b 42 04             	mov    0x4(%edx),%eax
    1038:	8d 34 c2             	lea    (%edx,%eax,8),%esi
    103b:	39 f1                	cmp    %esi,%ecx
    103d:	74 3a                	je     1079 <free+0x79>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
  } else
    p->s.ptr = bp;
    103f:	89 0a                	mov    %ecx,(%edx)
  freep = p;
}
    1041:	5b                   	pop    %ebx
  freep = p;
    1042:	89 15 68 16 00 00    	mov    %edx,0x1668
}
    1048:	5e                   	pop    %esi
    1049:	5f                   	pop    %edi
    104a:	5d                   	pop    %ebp
    104b:	c3                   	ret    
    104c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    1050:	39 c2                	cmp    %eax,%edx
    1052:	72 c4                	jb     1018 <free+0x18>
    1054:	39 c1                	cmp    %eax,%ecx
    1056:	73 c0                	jae    1018 <free+0x18>
  if(bp + bp->s.size == p->s.ptr){
    1058:	8b 73 fc             	mov    -0x4(%ebx),%esi
    105b:	8d 3c f1             	lea    (%ecx,%esi,8),%edi
    105e:	39 f8                	cmp    %edi,%eax
    1060:	75 d0                	jne    1032 <free+0x32>
    bp->s.size += p->s.ptr->s.size;
    1062:	03 70 04             	add    0x4(%eax),%esi
    1065:	89 73 fc             	mov    %esi,-0x4(%ebx)
    bp->s.ptr = p->s.ptr->s.ptr;
    1068:	8b 02                	mov    (%edx),%eax
    106a:	8b 00                	mov    (%eax),%eax
    106c:	89 43 f8             	mov    %eax,-0x8(%ebx)
  if(p + p->s.size == bp){
    106f:	8b 42 04             	mov    0x4(%edx),%eax
    1072:	8d 34 c2             	lea    (%edx,%eax,8),%esi
    1075:	39 f1                	cmp    %esi,%ecx
    1077:	75 c6                	jne    103f <free+0x3f>
    p->s.size += bp->s.size;
    1079:	03 43 fc             	add    -0x4(%ebx),%eax
  freep = p;
    107c:	89 15 68 16 00 00    	mov    %edx,0x1668
    p->s.size += bp->s.size;
    1082:	89 42 04             	mov    %eax,0x4(%edx)
    p->s.ptr = bp->s.ptr;
    1085:	8b 43 f8             	mov    -0x8(%ebx),%eax
    1088:	89 02                	mov    %eax,(%edx)
}
    108a:	5b                   	pop    %ebx
    108b:	5e                   	pop    %esi
    108c:	5f                   	pop    %edi
    108d:	5d                   	pop    %ebp
    108e:	c3                   	ret    
    108f:	90                   	nop

00001090 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
    1090:	55                   	push   %ebp
    1091:	89 e5                	mov    %esp,%ebp
    1093:	57                   	push   %edi
    1094:	56                   	push   %esi
    1095:	53                   	push   %ebx
    1096:	83 ec 1c             	sub    $0x1c,%esp
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
    1099:	8b 45 08             	mov    0x8(%ebp),%eax
  if((prevp = freep) == 0){
    109c:	8b 3d 68 16 00 00    	mov    0x1668,%edi
  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
    10a2:	8d 70 07             	lea    0x7(%eax),%esi
    10a5:	c1 ee 03             	shr    $0x3,%esi
    10a8:	83 c6 01             	add    $0x1,%esi
  if((prevp = freep) == 0){
    10ab:	85 ff                	test   %edi,%edi
    10ad:	0f 84 ad 00 00 00    	je     1160 <malloc+0xd0>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    10b3:	8b 07                	mov    (%edi),%eax
    if(p->s.size >= nunits){
    10b5:	8b 48 04             	mov    0x4(%eax),%ecx
    10b8:	39 f1                	cmp    %esi,%ecx
    10ba:	73 71                	jae    112d <malloc+0x9d>
    10bc:	81 fe 00 10 00 00    	cmp    $0x1000,%esi
    10c2:	bb 00 10 00 00       	mov    $0x1000,%ebx
    10c7:	0f 43 de             	cmovae %esi,%ebx
  p = sbrk(nu * sizeof(Header));
    10ca:	8d 0c dd 00 00 00 00 	lea    0x0(,%ebx,8),%ecx
    10d1:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
    10d4:	eb 1b                	jmp    10f1 <malloc+0x61>
    10d6:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    10dd:	8d 76 00             	lea    0x0(%esi),%esi
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    10e0:	8b 10                	mov    (%eax),%edx
    if(p->s.size >= nunits){
    10e2:	8b 4a 04             	mov    0x4(%edx),%ecx
    10e5:	39 f1                	cmp    %esi,%ecx
    10e7:	73 4f                	jae    1138 <malloc+0xa8>
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
    10e9:	8b 3d 68 16 00 00    	mov    0x1668,%edi
    10ef:	89 d0                	mov    %edx,%eax
    10f1:	39 c7                	cmp    %eax,%edi
    10f3:	75 eb                	jne    10e0 <malloc+0x50>
  p = sbrk(nu * sizeof(Header));
    10f5:	83 ec 0c             	sub    $0xc,%esp
    10f8:	ff 75 e4             	pushl  -0x1c(%ebp)
    10fb:	e8 5b fc ff ff       	call   d5b <sbrk>
  if(p == (char*)-1)
    1100:	83 c4 10             	add    $0x10,%esp
    1103:	83 f8 ff             	cmp    $0xffffffff,%eax
    1106:	74 1b                	je     1123 <malloc+0x93>
  hp->s.size = nu;
    1108:	89 58 04             	mov    %ebx,0x4(%eax)
  free((void*)(hp + 1));
    110b:	83 ec 0c             	sub    $0xc,%esp
    110e:	83 c0 08             	add    $0x8,%eax
    1111:	50                   	push   %eax
    1112:	e8 e9 fe ff ff       	call   1000 <free>
  return freep;
    1117:	a1 68 16 00 00       	mov    0x1668,%eax
      if((p = morecore(nunits)) == 0)
    111c:	83 c4 10             	add    $0x10,%esp
    111f:	85 c0                	test   %eax,%eax
    1121:	75 bd                	jne    10e0 <malloc+0x50>
        return 0;
  }
}
    1123:	8d 65 f4             	lea    -0xc(%ebp),%esp
        return 0;
    1126:	31 c0                	xor    %eax,%eax
}
    1128:	5b                   	pop    %ebx
    1129:	5e                   	pop    %esi
    112a:	5f                   	pop    %edi
    112b:	5d                   	pop    %ebp
    112c:	c3                   	ret    
    if(p->s.size >= nunits){
    112d:	89 c2                	mov    %eax,%edx
    112f:	89 f8                	mov    %edi,%eax
    1131:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
      if(p->s.size == nunits)
    1138:	39 ce                	cmp    %ecx,%esi
    113a:	74 54                	je     1190 <malloc+0x100>
        p->s.size -= nunits;
    113c:	29 f1                	sub    %esi,%ecx
    113e:	89 4a 04             	mov    %ecx,0x4(%edx)
        p += p->s.size;
    1141:	8d 14 ca             	lea    (%edx,%ecx,8),%edx
        p->s.size = nunits;
    1144:	89 72 04             	mov    %esi,0x4(%edx)
      freep = prevp;
    1147:	a3 68 16 00 00       	mov    %eax,0x1668
}
    114c:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return (void*)(p + 1);
    114f:	8d 42 08             	lea    0x8(%edx),%eax
}
    1152:	5b                   	pop    %ebx
    1153:	5e                   	pop    %esi
    1154:	5f                   	pop    %edi
    1155:	5d                   	pop    %ebp
    1156:	c3                   	ret    
    1157:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    115e:	66 90                	xchg   %ax,%ax
    base.s.ptr = freep = prevp = &base;
    1160:	c7 05 68 16 00 00 6c 	movl   $0x166c,0x1668
    1167:	16 00 00 
    base.s.size = 0;
    116a:	bf 6c 16 00 00       	mov    $0x166c,%edi
    base.s.ptr = freep = prevp = &base;
    116f:	c7 05 6c 16 00 00 6c 	movl   $0x166c,0x166c
    1176:	16 00 00 
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    1179:	89 f8                	mov    %edi,%eax
    base.s.size = 0;
    117b:	c7 05 70 16 00 00 00 	movl   $0x0,0x1670
    1182:	00 00 00 
    if(p->s.size >= nunits){
    1185:	e9 32 ff ff ff       	jmp    10bc <malloc+0x2c>
    118a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        prevp->s.ptr = p->s.ptr;
    1190:	8b 0a                	mov    (%edx),%ecx
    1192:	89 08                	mov    %ecx,(%eax)
    1194:	eb b1                	jmp    1147 <malloc+0xb7>
