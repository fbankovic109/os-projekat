#include "../h/TCB.hpp"

#include "../h/Scheduler.hpp"
#include "../h/syscall_c.hpp"

TCB* TCB::running = nullptr;
TCB* TCB::idleThread = nullptr;

unsigned long TCB::timeSliceCounter = 0;

TCB::TCB() :
    context{0, 0},
    kernelThread(false),
    finished(false),
    blocked(false),
    waitError(false),
    body(nullptr),
    arg(nullptr),
    stack(nullptr),
    timeSlice(DEFAULT_TIME_SLICE)
{
}

TCB::TCB(Body body, void* arg, unsigned long* stack, bool kernelThread) :
    context{0, 0},
    kernelThread(kernelThread),
    finished(false),
    blocked(false),
    waitError(false),
    body(body),
    arg(arg),
    stack(stack),
    timeSlice(DEFAULT_TIME_SLICE)
{
    context.ra = (unsigned long)&TCB::threadWrapper;
    context.sp = (unsigned long)stack & ~0xFUL;

    context.s0 = 0;
    context.s1 = 0;
    context.s2 = 0;
    context.s3 = 0;
    context.s4 = 0;
    context.s5 = 0;
    context.s6 = 0;
    context.s7 = 0;
    context.s8 = 0;
    context.s9 = 0;
    context.s10 = 0;
    context.s11 = 0;
}

void TCB::idleBody(void*)
{
    while (true)
    {
    }
}

int TCB::initializeIdle()
{
    size_t blocks = (DEFAULT_STACK_SIZE + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;

    void* stackBase = MemoryAllocator::getInstance().mem_alloc(blocks);

    if (stackBase == nullptr) return -1;

    unsigned long* stackTop = (unsigned long*)((char*)stackBase + DEFAULT_STACK_SIZE);

    idleThread = new TCB(TCB::idleBody, nullptr, stackTop,true);

    if (idleThread == nullptr)
    {
        MemoryAllocator::getInstance().mem_free(stackBase);
        return -1;
    }

    return 0;
}

void TCB::popSppSpie()
{
    asm volatile ("csrw sepc, ra");

    constexpr unsigned long SSTATUS_SPP = 1UL << 8;
    constexpr unsigned long SSTATUS_SPIE = 1UL << 5;

    asm volatile("csrc sstatus, %0" : : "r"(SSTATUS_SPP));
    asm volatile("csrs sstatus, %0" : : "r"(SSTATUS_SPIE));

    asm volatile("sret");
}

void TCB::threadWrapper()
{
    if (!TCB::running->isKernelThread()) popSppSpie();
    else
    {
        constexpr unsigned long SSTATUS_SIE = 1UL << 1;
        asm volatile("csrs sstatus, %0" : : "r"(SSTATUS_SIE));
    }

    running->body(running->arg);
    thread_exit();

    while (true) {}
}

void TCB::dispatch()
{
    TCB* old = running;

    if (old != idleThread && !old->isFinished() && !old->isBlocked())
    {
        Scheduler::getInstance().put(old);
    }
    TCB* nextThread = Scheduler::getInstance().get();

    if (!nextThread) nextThread = idleThread;
    if (nextThread == nullptr || nextThread == old) return;

    running = nextThread;

    contextSwitch(old->getContext(), running->getContext());
}

void* TCB::operator new(size_t size)
{
    size_t blocks =
        (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;

    return MemoryAllocator::getInstance().mem_alloc(blocks);
}

void TCB::operator delete(void* ptr)
{
    MemoryAllocator::getInstance().mem_free(ptr);
}