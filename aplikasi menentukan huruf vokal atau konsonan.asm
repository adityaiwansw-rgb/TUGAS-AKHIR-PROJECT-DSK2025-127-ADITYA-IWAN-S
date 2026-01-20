.MODEL SMALL
.ORG 100h

.DATA
    msg1    db 'Masukkan satu huruf: $'
    vokal   db ' Adalah Huruf Vokal$'
    ulang   db ' Adalah Huruf Konsonan$'
    invalid db ' Karakter tidak valid$'
    enter   db 0dh,0ah,'$'

.CODE
proses:
    
    mov ah, 09h
    lea dx, msg1
    int 21h
  
    mov ah, 01h
    int 21h
    mov bl, al

    mov ah, 09h
    lea dx, enter
    int 21h
 
    mov ah, 02h
    mov dl, bl
    int 21h

    cmp bl, 'A'
    jb bukan_huruf
    cmp bl, 'Z'
    jbe cek_vokal

    cmp bl, 'a'
    jb bukan_huruf
    cmp bl, 'z'
    ja bukan_huruf

cek_vokal:
   
    cmp bl, 'a'
    je huruf_vokal
    cmp bl, 'i'
    je huruf_vokal
    cmp bl, 'u'
    je huruf_vokal
    cmp bl, 'e'
    je huruf_vokal
    cmp bl, 'o'
    je huruf_vokal

    cmp bl, 'A'
    je huruf_vokal
    cmp bl, 'I'
    je huruf_vokal
    cmp bl, 'U'
    je huruf_vokal
    cmp bl, 'E'
    je huruf_vokal
    cmp bl, 'O'
    je huruf_vokal

  
    mov ah, 09h
    lea dx, ulang
    int 21h

    mov ah, 09h
    lea dx, enter
    int 21h
    jmp proses

bukan_huruf:
    mov ah, 09h
    lea dx, invalid
    int 21h

    mov ah, 09h
    lea dx, enter
    int 21h
    jmp proses

huruf_vokal:
    mov ah, 09h
    lea dx, vokal
    int 21h

    mov ah, 4Ch
    int 21h
