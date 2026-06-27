#ifndef TCB_HPP
#define TCB_HPP

#include "../lib/hw.h"

class TCB {
public:

    using Body = void (*)(void*);

    TCB();
    TCB(Body body, void* arg, unsigned long* stack, bool kernelThread = false);

    struct Context {
        unsigned long ra;
        unsigned long sp;

        unsigned long s0;
        unsigned long s1;
        unsigned long s2;
        unsigned long s3;
        unsigned long s4;
        unsigned long s5;
        unsigned long s6;
        unsigned long s7;
        unsigned long s8;
        unsigned long s9;
        unsigned long s10;
        unsigned long s11;
    };

    Context* getContext()
    {
        return &context;
    }

    static TCB* getRunning()
    {
        return running;
    }

    static void setRunning(TCB* newRunning)
    {
        running = newRunning;
    }

    void setFinished(bool fin)
    {
        finished = fin;
    }

    bool isFinished()
    {
        return finished;
    }

    bool isBlocked()
    {
        return blocked;
    }

    void setBlocked(bool block)
    {
        blocked = block;
    }

    void setWaitError(bool value)
    {
        waitError = value;
    }

    bool getWaitError() const
    {
        return waitError;
    }

    unsigned long getTimeSlice() const
    {
        return timeSlice;
    }

    bool isKernelThread() const
    {
        return kernelThread;
    }

    void setKernelThread(bool value)
    {
        kernelThread = value;
    }

    static void popSppSpie();

    static void threadWrapper();
    static void dispatch();
    void* operator new(size_t size);
    void operator delete(void* ptr);

    static unsigned long timeSliceCounter;

    static int initializeIdle();

private:
    Context context;
    bool kernelThread;
    bool finished;
    bool blocked;
    bool waitError;
    Body body;
    void *arg;
    unsigned long* stack;

    unsigned long timeSlice;

    static TCB* running;

    static TCB* idleThread;
    static void idleBody(void*);
};

extern "C" void contextSwitch(TCB::Context* oldContext, TCB::Context* newContext);

#endif
