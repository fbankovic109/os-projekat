#include "../h/TrapHandler.hpp"
#include "../h/KSemaphore.hpp"
#include "../h/MemoryAllocator.hpp"
#include "../h/TCB.hpp"
#include "../h/Scheduler.hpp"
#include "../h/syscall_c.hpp"
#include "../h/SleepQueue.hpp"
#include "../h/KConsole.hpp"


#include "../lib/hw.h"


extern void printStr(const char* s);

extern "C" void handleTrap(TrapFrame* frame)
{
    unsigned long scauseValue;

    asm volatile("csrr %0, scause" : "=r"(scauseValue));

    if (scauseValue == 8 || scauseValue == 9)
    {
        unsigned long sepc;
        unsigned long sstatus;
        asm volatile("csrr %0, sstatus" : "=r"(sstatus));
        asm volatile("csrr %0, sepc" : "=r"(sepc));

        sepc += 4;

        switch (frame->a0)
        {
        case 0x01:
            {
                void* result =
                    MemoryAllocator::getInstance().mem_alloc(frame->a1);

                frame->a0 = (unsigned long)result;
                break;
            }

        case 0x02:
            {
                int result =
                    MemoryAllocator::getInstance().mem_free(
                        (void*)frame->a1
                    );

                frame->a0 = (unsigned long)result;
                break;
            }

        case 0x11:
            {
                thread_t* handle = (thread_t*)frame->a1;
                TCB::Body body = (TCB::Body)frame->a2;
                void* arg = (void*)frame->a3;
                unsigned long* stack =
                    (unsigned long*)frame->a4;

                if (handle == nullptr ||
                    body == nullptr ||
                    stack == nullptr)
                {
                    frame->a0 = (unsigned long)-1;
                }
                else
                {
                    TCB* thread = new TCB(body, arg, stack, false);

                    if (thread == nullptr)
                    {
                        frame->a0 = (unsigned long)-1;
                    }
                    else
                    {
                        Scheduler::getInstance().put(thread);
                        *handle = (thread_t)thread;
                        frame->a0 = 0;
                    }
                }

                break;
            }

        case 0x12:
            {
                TCB* running = TCB::getRunning();

                if (running == nullptr)
                {
                    frame->a0 = (unsigned long)-1;
                }
                else
                {
                    frame->a0 = 0;
                    running->setFinished(true);
                    TCB::dispatch();
                }

                break;
            }

        case 0x13:
            {
                frame->a0 = 0;
                TCB::dispatch();
                break;
            }

        case 0x21:
            {
                sem_t* handle = (sem_t*)frame->a1;
                unsigned init = (unsigned)frame->a2;
                if (handle == nullptr)
                {
                    frame->a0 = (unsigned long)-1;
                }
                else
                {
                    KSemaphore* semaphore = new KSemaphore(init);
                    if (semaphore == nullptr)
                    {
                        frame->a0 = (unsigned long)-1;
                    }
                    else
                    {
                        *handle = (sem_t)semaphore;
                        frame->a0 = 0;
                    }
                }
                break;
            }
        case 0x22:
            {
                sem_t handle = (sem_t)frame->a1;
                if (handle == nullptr)
                {
                    frame->a0 = (unsigned long)-1;
                }else
                {
                    KSemaphore* semaphore = (KSemaphore*)handle;
                    int result = semaphore->close();
                    frame->a0 = (unsigned long)result;
                }
                break;
            }
        case 0x23:
            {
                sem_t handle = (sem_t)frame->a1;
                if (handle == nullptr)
                {
                    frame->a0 = (unsigned long)-1;
                }else
                {
                    KSemaphore* semaphore = (KSemaphore*)handle;
                    int result = semaphore->wait();
                    frame->a0 = (unsigned long)result;
                }
                break;
            }
        case 0x24:
            {
                sem_t handle = (sem_t)frame->a1;
                if (handle == nullptr)
                {
                    frame->a0 = (unsigned long)-1;
                }else
                {
                    KSemaphore* semaphore = (KSemaphore*)handle;
                    int result = semaphore->signal();
                    frame->a0 = (unsigned long)result;
                }
                break;
            }
        case 0x25:
            {
                sem_t handle = (sem_t)frame->a1;
                unsigned n = (unsigned)frame->a2;

                if (handle == nullptr) frame->a0 = (unsigned long)-1;
                else
                {
                    KSemaphore* semaphore = (KSemaphore*)handle;
                    frame->a0 = (unsigned long)semaphore->wait_n(n);
                }
                break;
            }
        case 0x26:
            {
                sem_t handle = (sem_t)frame->a1;
                unsigned n = (unsigned)frame->a2;

                if (handle == nullptr) frame->a0 = (unsigned long)-1;
                else
                {
                    KSemaphore* semaphore = (KSemaphore*)handle;
                    frame->a0 = (unsigned long)semaphore->signal_n(n);
                }
                break;
            }
        case 0x31:
            {
                time_t time = (time_t)frame->a1;
                int result = SleepQueue::getInstance().put(TCB::getRunning(),
                    time);

                if (result == 0) TCB::dispatch();
                frame->a0 = (unsigned long)result;
                break;
            }
        case 0x41:
            {
                char c = KConsole::getInstance().get();
                frame->a0 = (unsigned long)c;
                break;
            }
        case 0x42:
            {
                char c = (char)frame->a1;

                KConsole::getInstance().put(c);

                frame->a0 = 0;
                break;
            }

        default:
            {
                frame->a0 = (unsigned long)-1;
                break;
            }
        }
        asm volatile("csrw sstatus, %0" : : "r"(sstatus));
        asm volatile("csrw sepc, %0" : :"r"(sepc));
    }
    else if (scauseValue == 0x8000000000000001UL)
    {
        constexpr unsigned long SIP_SSIP = 1UL << 1;

        asm volatile("csrc sip, %0" : : "r"(SIP_SSIP));

        SleepQueue::getInstance().tick();

        TCB::timeSliceCounter++;

        if (TCB::getRunning() &&
            TCB::timeSliceCounter >= TCB::getRunning()->getTimeSlice())
        {
            unsigned long sepc;
            unsigned long sstatus;
            asm volatile("csrr %0, sstatus" : "=r"(sstatus));
            asm volatile("csrr %0, sepc" : "=r"(sepc));

            TCB::timeSliceCounter = 0;
            TCB::dispatch();

            asm volatile("csrw sstatus, %0" : : "r"(sstatus));
            asm volatile("csrw sepc, %0" : :"r"(sepc));
        }

        // constexpr unsigned long SIP_SSIP = 1UL << 1;
        //
        // asm volatile("csrc sip, %0" : : "r"(SIP_SSIP));
    }
    else if (scauseValue == 0x8000000000000009UL)
    {
        int irq = plic_claim();
        if (irq == 10) KConsole::getInstance().handleInterrupt();
        if (irq != 0) plic_complete(irq);
    }

}

void initializeTrap()
{
    unsigned long trapAddress = (unsigned long) trapEntry;

    asm volatile ("csrw stvec, %0" : : "r" (trapAddress));

    constexpr unsigned long SIE_SSIE = 1UL << 1;
    constexpr unsigned long SIE_SEIE = 1UL << 9;
    constexpr unsigned long SSTATUS_SIE = 1UL << 1;

    asm volatile("csrs sie, %0" : : "r"(SIE_SSIE | SIE_SEIE));
    asm volatile("csrs sstatus, %0" : : "r"(SSTATUS_SIE));
}
