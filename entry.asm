format PE64 console 5.0
entry _entry

section '.text' code readable executable

_entry:
    sub rsp, 40
    mov rcx, -11
    call [GetStdHandle]
    mov rbx, rax

    mov rcx, rbx
    lea rdx, [msg]
    mov r8, msg_len
    lea r9, [dummy]
    mov qword [rsp+32], 0
    call [WriteFile]

    xor rcx, rcx
    call [ExitProcess]

section '.data' data readable writeable
    msg db "Hello, world", 0Dh, 0Ah
    msg_len = $ - msg
    dummy dq 0

section '.idata' import data readable
    dd RVA kernel_lookup, 0, 0, RVA kernel_name, RVA kernel_iat
    dd 0, 0, 0, 0, 0

kernel_lookup:
    dq RVA kernel_GetStdHandle
    dq RVA kernel_WriteFile
    dq RVA kernel_ExitProcess
    dq 0

kernel_iat:
GetStdHandle dq RVA kernel_GetStdHandle
WriteFile dq RVA kernel_WriteFile
ExitProcess dq RVA kernel_ExitProcess
    dq 0

kernel_name db 'kernel32.dll', 0

kernel_GetStdHandle dw 0
    db 'GetStdHandle', 0
kernel_WriteFile dw 0
    db 'WriteFile', 0
kernel_ExitProcess dw 0
    db 'ExitProcess', 0