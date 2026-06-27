#include "../h/syscall_c.hpp"

#include "../h/MemoryAllocator.hpp"

void* mem_alloc (size_t size)
{
    if (size == 0) return nullptr;
    size_t blocks = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;

    register unsigned long a0 asm("a0") = 0x01;
    register unsigned long a1 asm("a1") = blocks;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1) : "memory");

    return (void*)a0;
}

int mem_free(void* ptr)
{
    if (ptr == nullptr) return -1;
    register unsigned long a0 asm("a0") = 0x02;
    register unsigned long a1 asm("a1") = (unsigned long) ptr;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1) : "memory");

    return (int)a0;
}

int thread_create(thread_t* handle, void (*start_routine)(void*), void* arg)
{
    if (handle == nullptr || start_routine == nullptr) return -1;

    *handle = nullptr;

    void* stackMem = mem_alloc(DEFAULT_STACK_SIZE);

    if (!stackMem) return -1;

    unsigned long stackTop = (unsigned long) stackMem + DEFAULT_STACK_SIZE;

    register unsigned long a0 asm("a0") = 0x11;
    register unsigned long a1 asm("a1") = (unsigned long)handle;
    register unsigned long a2 asm("a2") = (unsigned long)start_routine;
    register unsigned long a3 asm("a3") = (unsigned long)arg;
    register unsigned long a4 asm("a4") = stackTop;

    asm volatile("ecall" : "+r"(a0) : "r"(a1), "r"(a2), "r"(a3), "r"(a4): "memory");

    int result = (int)a0;

    if (result < 0) mem_free(stackMem);
    return result;
}

void thread_dispatch ()
{
    register unsigned long a0 asm("a0") = 0x13;
    asm volatile ("ecall" : "+r"(a0) : : "memory");
}

int thread_exit()
{
    register unsigned long a0 asm("a0") = 0x12;
    asm volatile ("ecall" : "+r"(a0) : : "memory");

    return (int)a0;
}

int sem_open(sem_t* handle, unsigned init)
{
    if (handle == nullptr) return -1;

    *handle = nullptr;
    register unsigned long a0 asm("a0") = 0x21;
    register unsigned long a1 asm("a1") = (unsigned long)handle;
    register unsigned long a2 asm("a2") = (unsigned long)init;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1), "r"(a2): "memory");
    return (int)a0;
}

int sem_close(sem_t handle)
{
    if (handle == nullptr) return -1;

    register unsigned long a0 asm("a0") = 0x22;
    register unsigned long a1 asm("a1") = (unsigned long)handle;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1) : "memory");
    return (int)a0;
}

int sem_wait(sem_t id)
{
    if (id == nullptr) return -1;

    register unsigned long a0 asm("a0") = 0x23;
    register unsigned long a1 asm("a1") = (unsigned long)id;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1): "memory");
    return (int)a0;
}

int sem_signal(sem_t id)
{
    if (id == nullptr) return -1;

    register unsigned long a0 asm("a0") = 0x24;
    register unsigned long a1 asm("a1") = (unsigned long)id;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1): "memory");
    return (int)a0;
}

int sem_wait_n(sem_t id, unsigned n)
{
    if (id == nullptr || n == 0) return -1;

    register unsigned long a0 asm("a0") = 0x25;
    register unsigned long a1 asm("a1") = (unsigned long)id;
    register unsigned long a2 asm("a2") = (unsigned long)n;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1), "r"(a2) : "memory");

    return (int)a0;
}

int sem_signal_n(sem_t id, unsigned n)
{
    if (id == nullptr || n == 0) return -1;

    register unsigned long a0 asm("a0") = 0x26;
    register unsigned long a1 asm("a1") = (unsigned long)id;
    register unsigned long a2 asm("a2") = (unsigned long)n;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1), "r"(a2) : "memory");

    return (int)a0;
}

int time_sleep(time_t time)
{
    register unsigned long a0 asm("a0") = 0x31;
    register unsigned long a1 asm("a1") = time;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1): "memory");

    return (int)a0;
}

void putc(char c)
{
    register unsigned long a0 asm("a0") = 0x42;
    register unsigned long a1 asm("a1") = (unsigned long)c;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1): "memory");
}

char getc()
{
    register unsigned long a0 asm("a0") = 0x41;

    asm volatile ("ecall" : "+r"(a0) : : "memory");

    return (char)a0;
}
